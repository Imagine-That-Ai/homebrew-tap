cask "cookie" do
  version "1.0.6"
  sha256 "6e95bf78d01d4fb081bc7f4428152c30197c9c5723848b9b5bad57f5b407d2e9"

  url "https://github.com/Imagine-That-Ai/cookie-releases/releases/download/v#{version}/Cookie-#{version}.dmg"
  name "Cookie"
  desc "Cozy native Mac focus & body-double companion with 25 living worlds, procedural soundscapes, and window parkour"
  homepage "https://cookie.imagine-that.ai/"

  livecheck do
    url "https://cookie.imagine-that.ai/appcast.xml"
    strategy :sparkle, &:short_version
  end

  auto_updates true
  depends_on macos: ">= :sonoma"
  depends_on arch: :arm64

  app "Cookie.app"

  zap trash: [
    "~/Library/Application Support/Cookie",
    "~/Library/Caches/ai.imaginethat.cookie",
    "~/Library/Preferences/ai.imaginethat.cookie.plist",
  ]
end
