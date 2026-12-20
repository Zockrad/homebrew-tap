cask "zockrad@alpha" do
  arch arm: "arm64", intel: "amd64"
  version "0.0.0-alpha.82"
  sha256 arm:   "1faf35c8964dc80beb3546f717b6ac1085c7f842ad88232c344b33e98c95c0dd",
         intel: "f85d3e19eb2c41cc584d49cab21013ab397eb329dd6565ec849098b588c53368"

  url "https://github.com/Zockrad/Zockrad/releases/download/v#{version}/zockrad-darwin-#{arch}-#{version}.dmg"
  name "Zockrad"
  desc "LAN party companion"
  homepage "https://github.com/Zockrad/Zockrad"

  conflicts_with cask: "zockrad"
  app "Zockrad.app"
end
