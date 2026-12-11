cask "cookie" do
  version "1.0.0"
  sha256 "4c8ea6f9638dc9106cbcc0a7215786e29e0954a7eee554aef683667862516635"

  url "https://github.com/Imagine-That-Ai/cookie-releases/releases/download/v#{version}/Cookie-#{version}.dmg"
  name "Cookie"
  desc "Native Metal desktop buddy with window parkour, GPU habitats, and BYOK AI props"
  homepage "https://cookie.imagine-that.ai/"

  livecheck do
    url "https://cookie.imagine-that.ai/appcast.xml"
    strategy :sparkle, &:short_version
  end

  auto_updates true
  depends_on macos: ">= :sonoma"

  app "Cookie.app"

  zap trash: [
    "~/Library/Application Support/Cookie",
    "~/Library/Caches/ai.imaginethat.cookie",
    "~/Library/Preferences/ai.imaginethat.cookie.plist",
  ]
end
