class JawsCore < Formula
  desc "JAWS V2 Core and Beacon operator CLI"
  homepage "https://github.com/Jaws-Platform/core"
  version "0.22.0"
  license "MIT"

  keg_only "the jaws command must be selected explicitly when JAWS V1 is installed"

  depends_on :macos

  on_arm do
    url "https://github.com/Jaws-Platform/core/releases/download/v0.22.0/jaws-core-v0.22.0-darwin-arm64.tar.gz"
    sha256 "e9a808e64621a47b711a61e5bcc55af0448f379cdabf5eaad07d2dc3548126b0"
  end

  on_intel do
    url "https://github.com/Jaws-Platform/core/releases/download/v0.22.0/jaws-core-v0.22.0-darwin-amd64.tar.gz"
    sha256 "ca24697c1f7afd9b8fddc6d2f25a5cb08f36f42db9eda76ad6b508ba73293aff"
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
