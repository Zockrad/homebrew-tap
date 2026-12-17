cask "zockrad" do
  arch arm: "arm64", intel: "amd64"
  version "0.0.0-alpha.66"
  sha256 arm:   "b4a7a15b56500ce5cec6e5889f14b168515752dcf20f1066dcd1dc4bcb934703",
         intel: "af23af6f3f8b91d5d46df49a0c33fe4149394a04133754bc26e86b43ab6722e5"

  url "https://github.com/Zockrad/Zockrad/releases/download/v#{version}/zockrad-darwin-#{arch}-#{version}.dmg"
  name "Zockrad"
  desc "LAN party companion"
  homepage "https://github.com/Zockrad/Zockrad"

  conflicts_with cask: "zockrad@alpha"
  app "Zockrad.app"
end
