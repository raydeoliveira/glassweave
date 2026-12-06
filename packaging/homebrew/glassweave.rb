class Glassweave < Formula
  desc "Preview lenticular 3D displays and eye tracking via CLI or MCP"
  homepage "https://github.com/raydeoliveira/glassweave"
  version "0.2.0"
  license :cannot_represent

  depends_on arch: :arm64
  depends_on macos: :sonoma

  url "https://github.com/raydeoliveira/glassweave/releases/download/v0.2.0/glassweave-0.2.0-macos-arm64.tar.gz"
  # Placeholder until the 0.2.0 tarball is built: scripts/build_mcpb_and_sync_registry.py writes the real sha256.
  sha256 "11f0c04c114ddb3019bd38f1fa1710fb8cb17b93b4955693f6a3f1016340af7d"

  def install
    bin.install "glassweave"
    pkgshare.install "shaders"
    doc.install "README.md", "LICENSE", "SECURITY.md", "SKILL.md", "server.json"
  end

  test do
    assert_match "glassweave 0.2.0", shell_output("#{bin}/glassweave --version")
    describe_json = shell_output("#{bin}/glassweave --describe")
    assert_match "\"schema_version\":1", describe_json
    assert_match "Odyssey 3D", shell_output("#{bin}/glassweave probe --fixture samsung-odyssey-3d")
  end
end
