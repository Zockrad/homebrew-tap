cask "zockrad" do
  arch arm: "arm64", intel: "amd64"
  version "0.0.0-alpha.79"
  sha256 arm:   "f1048c626bac81b16092decebd3569e9402bb7df79e92bb82a521a0f6cb9805a",
         intel: "3843bac3604d3dce055c778d5bf8cebdbf419a5dc2b524c77e14562e95bbe055"

  url "https://github.com/Zockrad/Zockrad/releases/download/v#{version}/zockrad-darwin-#{arch}-#{version}.dmg"
  name "Zockrad"
  desc "LAN party companion"
  homepage "https://github.com/Zockrad/Zockrad"

  conflicts_with cask: "zockrad@alpha"
  app "Zockrad.app"
end
