cask "openbuds" do
  version "0.10.0"
  sha256 "08bed6305d0a6811a0bd9c50f6fd8c264545e7e09ab10a043fcb2c4bd30a5075"

  url "https://github.com/MicheledG/OpenBuds/releases/download/macos-v#{version}/OpenBuds-macOS-#{version}.zip"
  name "OpenBuds"
  desc "Menu bar controls for true-wireless earbuds"
  homepage "https://github.com/MicheledG/OpenBuds"

  livecheck do
    url :url
    regex(/^macos-v(\d+(?:\.\d+)+)$/i)
    strategy :github_releases
  end

  # From 0.10.0 OpenBuds can update itself; `brew upgrade --greedy` still works.
  auto_updates true
  depends_on macos: :sonoma

  app "OpenBuds.app"

  # The app is signed with a fixed self-signed certificate but not notarized.
  # Homebrew has verified the download against sha256 above, so skip the
  # Gatekeeper prompt for this personal tap (docs/install.md explains the tradeoff).
  # Then reopen the menu bar app, which `uninstall quit:` closed for the upgrade.
  postflight_steps do
    run "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "{{appdir}}/OpenBuds.app"]
    run "/usr/bin/open", args: ["-g", "{{appdir}}/OpenBuds.app"]
  end

  uninstall quit: "io.github.micheledg.openbuds"

  zap trash: [
    "~/Library/Caches/io.github.micheledg.openbuds",
    "~/Library/Preferences/io.github.micheledg.openbuds.plist",
    "~/Library/Saved Application State/io.github.micheledg.openbuds.savedState",
  ]

  caveats <<~EOS
    OpenBuds is not notarized; this cask removes the quarantine flag after
    installing, so macOS does not block the first launch.

    From 0.2.0 on, releases share one signing identity and macOS keeps the
    Bluetooth permission across updates. Allow Bluetooth once more when
    upgrading from 0.1.x.
  EOS
end
