class JawsCore < Formula
  desc "JAWS V2 Core and Beacon operator CLI"
  homepage "https://github.com/Jaws-Platform/core"
  version "0.31.0"
  license "MIT"

  keg_only "the jaws command must be selected explicitly when JAWS V1 is installed"

  depends_on :macos

  on_arm do
    url "https://github.com/Jaws-Platform/core/releases/download/v0.31.0/jaws-core-v0.31.0-darwin-arm64.tar.gz"
    sha256 "bc9ef2acf8d5a016553d20299654e7f193f68d3abfb29035aed7c9abbf2a934f"
  end

  on_intel do
    url "https://github.com/Jaws-Platform/core/releases/download/v0.31.0/jaws-core-v0.31.0-darwin-amd64.tar.gz"
    sha256 "c4d15dd760ebfcb0574b562ca2ea6a24dcff07cf974a70734b8d5ca118aaddb3"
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
