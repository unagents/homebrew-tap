cask "binone-verify" do
  version "0.10.0"
  sha256 "94196d78817df8a04e1cde918376285461ff7fe496f083075bbdfb2672680e1c"

  url "https://github.com/unagents/binone/releases/download/verify-v#{version}/binone-#{version}-signed.zip"
  name "binone (verification)"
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
