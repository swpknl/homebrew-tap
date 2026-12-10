cask "closequits" do
  version "1.0.1"
  sha256 "4d47a7e9b76d44e5138eb980d784e01b3c8b670f80fe24e5f6e0961811423479"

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
