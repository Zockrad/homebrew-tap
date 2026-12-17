cask "zockrad" do
  arch arm: "arm64", intel: "amd64"
  version "0.0.0-alpha.75"
  sha256 arm:   "7af5f86dc8413a99877c0b3b92c9a4ae9f2f9f0dc3525f6f68d73c1e3f868e1f",
         intel: "0741d06a0d047c601aec65cda131730992eacb049f8080b2ce1d2c159c9c348d"

  url "https://github.com/Zockrad/Zockrad/releases/download/v#{version}/zockrad-darwin-#{arch}-#{version}.dmg"
  name "Zockrad"
  desc "LAN party companion"
  homepage "https://github.com/Zockrad/Zockrad"

  conflicts_with cask: "zockrad@alpha"
  app "Zockrad.app"
end
