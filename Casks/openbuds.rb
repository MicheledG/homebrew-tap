cask "openbuds" do
  version "0.5.1"
  sha256 "78c446759935dd83bf30ba5ae67c014896c66a65317c789d51e7dc8f2a6c1f63"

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

  # The app is signed with a fixed self-signed certificate but not notarized.
  # Homebrew has verified the download against sha256 above, so skip the
  # Gatekeeper prompt for this personal tap (docs/install.md explains the tradeoff).
  postflight_steps do
    run "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "{{appdir}}/OpenBuds.app"]
  end

  caveats <<~EOS
    OpenBuds is not notarized; this cask removes the quarantine flag after
    installing, so macOS does not block the first launch.

    From 0.2.0 on, releases share one signing identity and macOS keeps the
    Bluetooth permission across updates. Allow Bluetooth once more when
    upgrading from 0.1.x.
  EOS
end
