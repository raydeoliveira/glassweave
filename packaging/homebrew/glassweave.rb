class Glassweave < Formula
  desc "Preview lenticular 3D displays and eye tracking via CLI or MCP"
  homepage "https://github.com/raydeoliveira/glassweave"
  version "0.2.3"
  license :cannot_represent

  on_macos do
    depends_on arch: :arm64
    depends_on macos: :sonoma
    url "https://github.com/raydeoliveira/glassweave/releases/download/v0.2.3/glassweave-0.2.3-macos-arm64.tar.gz"
    sha256 "79c893114af4596c95f08b4b756f53c8320d1769556fdb2cec98e0fe73c01dfb"
  end

  on_linux do
    depends_on arch: :x86_64
    url "https://github.com/raydeoliveira/glassweave/releases/download/v0.2.3/glassweave-0.2.3-linux-x86_64.tar.gz"
    sha256 "9ff5ec5242699bdae29e4d6889d36b7cf864e63a51f5828651850fff0a594df9"
  end

  def install
    bin.install "glassweave"
    pkgshare.install "shaders"
    doc.install "README.md", "LICENSE", "SECURITY.md", "SKILL.md", "server.json"
    doc.install "docs" if Dir.exist?("docs")
    doc.install "examples" if Dir.exist?("examples")
  end

  test do
    assert_match "glassweave 0.2.3", shell_output("#{bin}/glassweave --version")
    describe_json = shell_output("#{bin}/glassweave --describe")
    assert_match "\"schema_version\":1", describe_json
    assert_match "Odyssey 3D", shell_output("#{bin}/glassweave probe --fixture samsung-odyssey-3d")
  end
end
