cask "notchrobot" do
  version "2.7"
  sha256 "1522b1df9a2a9a7dc7bfc0bb37354e0ae9959f5546c27f58d381d40b9f2fc369"

  url "https://github.com/abdomo77/NotchRobot/releases/download/v#{version}/NotchRobot.zip"
  name "NotchRobot"
  desc "Robot in your MacBook notch that keeps an eye on Claude Code"
  homepage "https://github.com/abdomo77/NotchRobot"

  depends_on macos: ">= :ventura"
  depends_on arch: :arm64

  app "NotchRobot/NotchRobot.app"

  caveats <<~EOS
    NotchRobot is ad-hoc signed and not notarized. If macOS blocks the first
    launch, remove the quarantine flag:
      xattr -dr com.apple.quarantine /Applications/NotchRobot.app
    or reinstall with: brew install --no-quarantine abdomo77/notchrobot/notchrobot
  EOS
end
