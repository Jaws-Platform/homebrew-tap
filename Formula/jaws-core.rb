class JawsCore < Formula
  desc "JAWS V2 Core and Beacon operator CLI"
  homepage "https://github.com/Jaws-Platform/core"
  version "0.27.0"
  license "MIT"

  keg_only "the jaws command must be selected explicitly when JAWS V1 is installed"

  depends_on :macos

  on_arm do
    url "https://github.com/Jaws-Platform/core/releases/download/v0.27.0/jaws-core-v0.27.0-darwin-arm64.tar.gz"
    sha256 "d4b4a879c723914106bcf85a6b68764360ffa490b6fe5178b82ea822d5f4cf52"
  end

  on_intel do
    url "https://github.com/Jaws-Platform/core/releases/download/v0.27.0/jaws-core-v0.27.0-darwin-amd64.tar.gz"
    sha256 "59a9a8f5cd11da109d5c3e7741bf50ebddca8326adde45ce323811e5c8ec6bc2"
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
