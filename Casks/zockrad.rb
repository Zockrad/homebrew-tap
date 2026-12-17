cask "zockrad" do
  arch arm: "arm64", intel: "amd64"
  version "0.0.0-alpha.56"
  sha256 arm:   "4ed95da6bc15f08342e63df4dac5aab0a253261f485b963392209e9838337dd2",
         intel: "fab06fc4e392fd41559ec11dabd281d12abbf66753aa58869bce030755a50081"

  url "https://github.com/Zockrad/Zockrad/releases/download/v#{version}/zockrad-darwin-#{arch}-#{version}.dmg"
  name "Zockrad"
  desc "LAN party companion"
  homepage "https://github.com/Zockrad/Zockrad"

  conflicts_with cask: "zockrad@alpha"
  app "Zockrad.app"
end
