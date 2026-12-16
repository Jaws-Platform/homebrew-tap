class JawsCore < Formula
  desc "JAWS V2 Core and Beacon operator CLI"
  homepage "https://github.com/Jaws-Platform/core"
  version "0.40.0"
  license "MIT"

  keg_only "the jaws command must be selected explicitly when JAWS V1 is installed"

  depends_on :macos

  on_arm do
    url "https://github.com/Jaws-Platform/core/releases/download/v0.40.0/jaws-core-v0.40.0-darwin-arm64.tar.gz"
    sha256 "bdcff0c9eb4cecb1fa36e2b5ee2db0656698d97e24e7a2cbcc93b4225416bed5"
  end

  on_intel do
    url "https://github.com/Jaws-Platform/core/releases/download/v0.40.0/jaws-core-v0.40.0-darwin-amd64.tar.gz"
    sha256 "c5cb06416b1f42d43e6e1d6eae82e846a1e1d4d8367e41df5c89c6f1198b9303"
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
