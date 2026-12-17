cask "zockrad" do
  arch arm: "arm64", intel: "amd64"
  version "0.0.0-alpha.68"
  sha256 arm:   "ea27c2d51e2cdaf918bae062d8ea5e5cb37f387401c728f147bac9acf23908e5",
         intel: "b02a126730bc2e59968c863d86e63f3c860e6fd155d6f54b1f4c4164632104fc"

  url "https://github.com/Zockrad/Zockrad/releases/download/v#{version}/zockrad-darwin-#{arch}-#{version}.dmg"
  name "Zockrad"
  desc "LAN party companion"
  homepage "https://github.com/Zockrad/Zockrad"

  conflicts_with cask: "zockrad@alpha"
  app "Zockrad.app"
end
