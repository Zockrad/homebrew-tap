cask "zockrad@alpha" do
  arch arm: "arm64", intel: "amd64"
  version "0.0.0-alpha.77"
  sha256 arm:   "b40494cf1521e9f616d9a1d87cd4f6ecabb57dc8816209395f442d0f338d01fc",
         intel: "12cb5c726c12691036e40959dafb4381bbdd17d766df11cfd6d461a178c6e5cf"

  url "https://github.com/Zockrad/Zockrad/releases/download/v#{version}/zockrad-darwin-#{arch}-#{version}.dmg"
  name "Zockrad"
  desc "LAN party companion"
  homepage "https://github.com/Zockrad/Zockrad"

  conflicts_with cask: "zockrad"
  app "Zockrad.app"
end
