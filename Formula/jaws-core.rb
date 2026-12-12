class JawsCore < Formula
  desc "JAWS V2 Core and Beacon operator CLI"
  homepage "https://github.com/Jaws-Platform/core"
  version "0.28.0"
  license "MIT"

  keg_only "the jaws command must be selected explicitly when JAWS V1 is installed"

  depends_on :macos

  on_arm do
    url "https://github.com/Jaws-Platform/core/releases/download/v0.28.0/jaws-core-v0.28.0-darwin-arm64.tar.gz"
    sha256 "4e4ee8aadd9d7461f9c4c9f823b255c128467f977b01827590ab986ab5447b18"
  end

  on_intel do
    url "https://github.com/Jaws-Platform/core/releases/download/v0.28.0/jaws-core-v0.28.0-darwin-amd64.tar.gz"
    sha256 "4421389393034bf3a1aa7615ce3b77985932793abe3041ec0b7e5488cfef78ab"
  end

  def install
    bin.install "jaws"
    bin.install_symlink bin/"jaws" => "jaws-core"
    pkgshare.install "examples"
  end

  test do
    help = shell_output("#{bin}/jaws --help")
    assert_match(/^  core /, help)
    assert_match(/^  beacon /, help)
    assert_equal shell_output("#{bin}/jaws-core validate --help"), shell_output("#{bin}/jaws core validate --help")
  end
end
