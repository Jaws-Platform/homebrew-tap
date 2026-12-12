class JawsCore < Formula
  desc "JAWS V2 Core and Beacon operator CLI"
  homepage "https://github.com/Jaws-Platform/core"
  version "0.26.0"
  license "MIT"

  keg_only "the jaws command must be selected explicitly when JAWS V1 is installed"

  depends_on :macos

  on_arm do
    url "https://github.com/Jaws-Platform/core/releases/download/v0.26.0/jaws-core-v0.26.0-darwin-arm64.tar.gz"
    sha256 "362b6c02439b2e35628e1a6cb47958f50d106449816d98840749da6b9e9f852c"
  end

  on_intel do
    url "https://github.com/Jaws-Platform/core/releases/download/v0.26.0/jaws-core-v0.26.0-darwin-amd64.tar.gz"
    sha256 "63de1031a591f673c0d063882ea1584f9217a88e41952a4065309adff87bd49a"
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
