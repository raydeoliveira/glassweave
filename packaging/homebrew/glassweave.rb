class Glassweave < Formula
  desc "Preview lenticular 3D displays and eye tracking via CLI or MCP"
  homepage "https://github.com/raydeoliveira/glassweave"
  version "0.2.2"
  license :cannot_represent

  on_macos do
    depends_on arch: :arm64
    depends_on macos: :sonoma
    url "https://github.com/raydeoliveira/glassweave/releases/download/v0.2.2/glassweave-0.2.2-macos-arm64.tar.gz"
    sha256 "625774847a379222b98613265b7cf6b6d515cedf284d9ac6f9a56c16b4790759"
  end

  on_linux do
    depends_on arch: :x86_64
    url "https://github.com/raydeoliveira/glassweave/releases/download/v0.2.2/glassweave-0.2.2-linux-x86_64.tar.gz"
    sha256 "78929fcd7351d1678407bd6af803591745293eb4387c401b8e3f5b4ec1f12ba4"
  end

  def install
    bin.install "glassweave"
    pkgshare.install "shaders"
    doc.install "README.md", "LICENSE", "SECURITY.md", "SKILL.md", "server.json"
  end

  test do
    assert_match "glassweave 0.2.2", shell_output("#{bin}/glassweave --version")
    describe_json = shell_output("#{bin}/glassweave --describe")
    assert_match "\"schema_version\":1", describe_json
    assert_match "Odyssey 3D", shell_output("#{bin}/glassweave probe --fixture samsung-odyssey-3d")
  end
end
