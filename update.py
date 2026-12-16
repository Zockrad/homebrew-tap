"""Generate casks only from verified channel manifests and matching public DMGs."""
import hashlib
import json
from pathlib import Path
import re
import subprocess
import tempfile
from urllib.error import HTTPError
from urllib.request import urlopen

release = 'https://github.com/Zockrad/Zockrad/releases/download'
Path('Casks').mkdir(exist_ok=True)


def read(channel):
    url = f'https://zockrad.github.io/Zockrad/{channel}/latest.json'
    with tempfile.TemporaryDirectory() as tmp:
        path = Path(tmp, 'latest.json')
        try:
            with urlopen(url, timeout=30) as data:
                path.write_bytes(data.read())
        except HTTPError as e:
            if e.code == 404:
                return None
            raise
        sig = path.with_suffix('.json.asc')
        with urlopen(url + '.asc', timeout=30) as data:
            sig.write_bytes(data.read())
        subprocess.run(['gpg', '--verify', sig, path], check=True)
        manifest = json.loads(path.read_bytes())
        version = manifest['version']
        suffix = '' if channel == 'stable' else r'-alpha\.\d+'
        if manifest['channel'] != channel or not re.fullmatch(r'\d+\.\d+\.\d+'+suffix, version):
            raise ValueError('Wrong channel or version')
        return manifest


def render(name, manifest):
    version = manifest['version']
    target = Path('Casks', name + '.rb')
    digests = []
    for arch in ['arm64', 'amd64']:
        asset = f'zockrad-darwin-{arch}-{version}.dmg'
        digests.append(manifest['sha256'][asset])
    content = f'''cask "{name}" do
  arch arm: "arm64", intel: "amd64"
  version "{version}"
  sha256 arm:   "{digests[0]}",
         intel: "{digests[1]}"

  url "{release}/v#{{version}}/zockrad-darwin-#{{arch}}-#{{version}}.dmg"
  name "Zockrad"
  desc "LAN party companion"
  homepage "https://github.com/Zockrad/Zockrad"

  conflicts_with cask: "{'zockrad' if name.endswith('@alpha') else 'zockrad@alpha'}"
  app "Zockrad.app"
end
'''
    if target.exists() and target.read_text() == content:
        return
    for arch, expected in zip(['arm64', 'amd64'], digests):
        asset = f'zockrad-darwin-{arch}-{version}.dmg'
        with urlopen(f'{release}/v{version}/{asset}', timeout=120) as data:
            if hashlib.sha256(data.read()).hexdigest() != expected:
                raise ValueError(asset)
    target.write_text(content)


alpha = read('alpha')
stable = read('stable')
if alpha:
    render('zockrad@alpha', alpha)
default = Path('Casks/zockrad.rb')
if stable or (alpha and (not default.exists() or '-alpha.' in default.read_text())):
    render('zockrad', stable or alpha)
