cask "nexus-droid" do
  arch arm: "arm64"

  version "0.2.0"
  sha256 "141a9b19d693d666149f54afc0d960b2483063ff90660f263742ca6e532e8612"

  url "https://github.com/DestroyedTeam/NexusDroid/releases/download/v#{version}/Nexus-Droid-v#{version}-#{arch}-macos.zip",
      verified: "github.com/DestroyedTeam/NexusDroid/"
  name "Nexus Droid"
  desc "Native macOS Apple Silicon Android AVD workstation"
  homepage "https://github.com/DestroyedTeam/NexusDroid"

  depends_on arch: :arm64
  depends_on macos: ">= :sequoia"

  app "Nexus Droid.app"
  binary "#{appdir}/Nexus Droid.app/Contents/Resources/bin/nexus-droid"

  caveats <<~EOS
    Nexus Droid is distributed with an open-source inside-out ad-hoc signature
    (not Apple-notarized). If macOS Gatekeeper warns on first launch, install
    with `--no-quarantine` or clear quarantine on the installed app only:
      xattr -dr com.apple.quarantine "/Applications/Nexus Droid.app"

    Verify GitHub SLSA v1.0 build provenance anytime with:
      gh attestation verify Nexus-Droid-v#{version}-arm64-macos.zip --repo DestroyedTeam/NexusDroid
  EOS

  zap trash: [
    "~/Library/Application Support/NexusDroid",
    "~/Library/Preferences/dev.nexus.droid.plist",
  ]
end
