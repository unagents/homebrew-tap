cask "binone-verify-dmg" do
  version "0.10.0"
  sha256 "26ecc58780842a262a0b64aec9f07c1caa9c89a747ec3f18da31ea39e9e92308"

  url "https://github.com/unagents/binone/releases/download/verify-dmg-v#{version}/binone_#{version}_aarch64.dmg"
  name "binone (verification, dmg)"
  desc "Verification build of the binone client app"
  homepage "https://github.com/unagents/binone"

  depends_on arch: :arm64
  depends_on macos: :sequoia

  app "binone.app"

  preflight_steps do
    # The app is ad-hoc signed, so only the quarantine attribute is removed
    # (re-signing would break the hardened runtime flags).
    run "xattr", args: ["-dr", "com.apple.quarantine", "{{staged_path}}/binone.app"]
  end
end
