cask "cookie" do
  version "1.0.5"
  sha256 "fd3adf22601891221b4f521dc3e51b2506c5026e2be6bc488e23d77503aca6ae"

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
