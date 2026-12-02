cask "openbuds" do
  version "0.1.2"
  sha256 "85eac3a7675744789daf4fe627d837ad94558da8740bd526e9883df44ceb3176"

  url "https://github.com/MicheledG/OpenBuds/releases/download/macos-v#{version}/OpenBuds-macOS-#{version}.zip"
  name "OpenBuds"
  desc "Menu bar controls for true-wireless earbuds"
  homepage "https://github.com/MicheledG/OpenBuds"

  livecheck do
    url :url
    regex(/^macos-v(\d+(?:\.\d+)+)$/i)
    strategy :github_releases
  end

  depends_on macos: :sonoma

  app "OpenBuds.app"

  zap trash: [
    "~/Library/Caches/io.github.micheledg.openbuds",
    "~/Library/Preferences/io.github.micheledg.openbuds.plist",
    "~/Library/Saved Application State/io.github.micheledg.openbuds.savedState",
  ]

  caveats <<~EOS
    OpenBuds is ad-hoc signed and not notarized, so macOS blocks the first launch.
    Open it once, then allow it in System Settings > Privacy & Security > Open Anyway,
    or remove the quarantine flag:
      xattr -dr com.apple.quarantine #{appdir}/OpenBuds.app

    macOS asks for Bluetooth permission again after every update.
  EOS
end
