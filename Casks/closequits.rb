cask "closequits" do
  version "1.0.2"
  sha256 "a98669e3765b6b2232dbb5157b068a99c40acca493ba8b9c153f0adcf0b19847"

  url "https://github.com/swpknl/CloseQuits/releases/download/v#{version}/CloseQuits-#{version}.zip"
  name "CloseQuits"
  desc "Quit apps when their last window is closed"
  homepage "https://github.com/swpknl/CloseQuits"

  depends_on macos: :ventura

  app "CloseQuits.app"

  uninstall quit: "io.github.swpknl.closequits"

  zap trash: "~/Library/Preferences/io.github.swpknl.closequits.plist"

  caveats <<~EOS
    CloseQuits is not notarized. If macOS blocks it, try to open it once, then go to
    System Settings > Privacy & Security and click "Open Anyway".

    It also needs access under Privacy & Security > Accessibility.
  EOS
end
