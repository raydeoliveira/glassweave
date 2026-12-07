class Glassweave < Formula
  desc "Preview lenticular 3D displays and eye tracking via CLI or MCP"
  homepage "https://github.com/raydeoliveira/glassweave"
  version "0.2.1"
  license :cannot_represent

  on_macos do
    depends_on arch: :arm64
    depends_on macos: :sonoma
    url "https://github.com/raydeoliveira/glassweave/releases/download/v0.2.1/glassweave-0.2.1-macos-arm64.tar.gz"
    sha256 "7890c25575cc237524ece370e2d227be18e1c3863d4fdb72a89fbad76140a3d0"
  end

  on_linux do
    depends_on arch: :x86_64
    url "https://github.com/raydeoliveira/glassweave/releases/download/v0.2.1/glassweave-0.2.1-linux-x86_64.tar.gz"
    sha256 "f146647d2efa4b41cd61c9c44e9288354797062074696ae3f558525e5792ecd5"
  end

  def install
    bin.install "glassweave"
    pkgshare.install "shaders"
    doc.install "README.md", "LICENSE", "SECURITY.md", "SKILL.md", "server.json"
  end

  test do
    assert_match "glassweave 0.2.1", shell_output("#{bin}/glassweave --version")
    describe_json = shell_output("#{bin}/glassweave --describe")
    assert_match "\"schema_version\":1", describe_json
    assert_match "Odyssey 3D", shell_output("#{bin}/glassweave probe --fixture samsung-odyssey-3d")
  end
end
