cask "zockrad" do
  arch arm: "arm64", intel: "amd64"
  version "0.0.0-alpha.63"
  sha256 arm:   "a8a032c9f059883addb5b6897fea60db0c3b91abb91df00430709e0a22309842",
         intel: "5d075a2d75e8ea10882ec9edc3ac1553ecf5d9971c2795931cdb32095160cb5a"

  url "https://github.com/Zockrad/Zockrad/releases/download/v#{version}/zockrad-darwin-#{arch}-#{version}.dmg"
  name "Zockrad"
  desc "LAN party companion"
  homepage "https://github.com/Zockrad/Zockrad"

  conflicts_with cask: "zockrad@alpha"
  app "Zockrad.app"
end
