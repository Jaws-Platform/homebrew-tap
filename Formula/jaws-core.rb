class JawsCore < Formula
  desc "JAWS V2 Core and Beacon operator CLI"
  homepage "https://github.com/Jaws-Platform/core"
  version "0.30.0"
  license "MIT"

  keg_only "the jaws command must be selected explicitly when JAWS V1 is installed"

  depends_on :macos

  on_arm do
    url "https://github.com/Jaws-Platform/core/releases/download/v0.30.0/jaws-core-v0.30.0-darwin-arm64.tar.gz"
    sha256 "a4a633b74ce83eb0afa8b9aa4e9de0466a8ce4d63812eb1743f8e23efe605667"
  end

  on_intel do
    url "https://github.com/Jaws-Platform/core/releases/download/v0.30.0/jaws-core-v0.30.0-darwin-amd64.tar.gz"
    sha256 "22382daf99bf843b41deb19c9855cee29765ce47dc455f3d0419976a7e4b1945"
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
