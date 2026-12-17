cask "zockrad" do
  arch arm: "arm64", intel: "amd64"
  version "0.0.0-alpha.60"
  sha256 arm:   "5f111a47c31187b239973abbbcb95f1831e8b7b67c170eea8b4f3eb9426b59cb",
         intel: "c9ef32e2f1c27fe83642013b70f6268048e47866a8f3030c6e8c50f6724fbf41"

  url "https://github.com/Zockrad/Zockrad/releases/download/v#{version}/zockrad-darwin-#{arch}-#{version}.dmg"
  name "Zockrad"
  desc "LAN party companion"
  homepage "https://github.com/Zockrad/Zockrad"

  conflicts_with cask: "zockrad@alpha"
  app "Zockrad.app"
end
