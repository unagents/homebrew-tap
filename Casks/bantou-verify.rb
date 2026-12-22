cask "bantou-verify" do
  version "0.1.124-r20.1b"
  sha256 "89dca68c0df2e4d7cdaefa05b8dbbf7b41873ef0bf1b175c23ab97f263bd60f3"

  url "https://github.com/unagents/bantou/releases/download/verify-v#{version}/bantou_#{version}_aarch64.dmg"
  name "bantou (verification)"
  desc "Verification build of the multi-agent task bridge"
  homepage "https://github.com/unagents/bantou"

  conflicts_with cask: "bantou"
  depends_on arch: :arm64
  depends_on macos: :sequoia

  app "bantou.app"
  app "bantou-center.app"

  preflight_steps do
    # Self-signed (not notarized), so only the quarantine attribute is removed
    # (re-signing would break the hardened runtime flags).
    run "xattr", args: ["-dr", "com.apple.quarantine", "{{staged_path}}/bantou.app"]
    run "xattr", args: ["-dr", "com.apple.quarantine", "{{staged_path}}/bantou-center.app"]
  end
end
