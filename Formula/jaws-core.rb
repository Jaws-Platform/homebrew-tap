class JawsCore < Formula
  desc "JAWS V2 Core and Beacon operator CLI"
  homepage "https://github.com/Jaws-Platform/core"
  version "0.10.1"
  license "MIT"

  keg_only "the jaws command must be selected explicitly when JAWS V1 is installed"

  depends_on :macos

  on_arm do
    url "https://github.com/Jaws-Platform/core/releases/download/v0.10.1/jaws-core-v0.10.1-darwin-arm64.tar.gz"
    sha256 "d67537706d0068babf1e8b836616db4fc70e81551bc8b5293c441345dddceba6"
  end

  on_intel do
    url "https://github.com/Jaws-Platform/core/releases/download/v0.10.1/jaws-core-v0.10.1-darwin-amd64.tar.gz"
    sha256 "4f67ceecc369dffd30e224b1029471976ad85332251c0b6cf421674368a661a7"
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
