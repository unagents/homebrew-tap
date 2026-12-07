cask "binone" do
  version "0.5.2"
  sha256 "71e87713c155c2ae282cf3d655b42c38426fc9c3aedd5db36ab7950f2bd30781"

  url "https://github.com/unagents/binone/releases/download/v#{version}/binone_#{version}_aarch64.dmg"
  name "binone"
  desc "Client app for binone, a task-driven supporter on top of bantou"
  homepage "https://github.com/unagents/binone"

  depends_on arch: :arm64
  depends_on macos: :sequoia

  app "binone.app"

  preflight_steps do
    # The app is ad-hoc signed, so only the quarantine attribute is removed
    # (re-signing would break the hardened runtime flags).
    run "xattr", args: ["-dr", "com.apple.quarantine", "{{staged_path}}/binone.app"]
  end

  zap trash: [
    "~/Library/Application Support/jp.grrow.binone",
    "~/Library/Caches/jp.grrow.binone",
    "~/Library/WebKit/jp.grrow.binone",
  ]
end
