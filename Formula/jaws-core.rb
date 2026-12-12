class JawsCore < Formula
  desc "JAWS V2 Core and Beacon operator CLI"
  homepage "https://github.com/Jaws-Platform/core"
  version "0.25.0"
  license "MIT"

  keg_only "the jaws command must be selected explicitly when JAWS V1 is installed"

  depends_on :macos

  on_arm do
    url "https://github.com/Jaws-Platform/core/releases/download/v0.25.0/jaws-core-v0.25.0-darwin-arm64.tar.gz"
    sha256 "1c9332fbe9407495368ca27450a956f581afefab24faac5fa97dcc8c084da98a"
  end

  on_intel do
    url "https://github.com/Jaws-Platform/core/releases/download/v0.25.0/jaws-core-v0.25.0-darwin-amd64.tar.gz"
    sha256 "207b7147bf9c9012226bf43241db43cd38daaa75f120a5d571e081ff525114fd"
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
