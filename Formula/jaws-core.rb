class JawsCore < Formula
  desc "JAWS V2 Core and Beacon operator CLI"
  homepage "https://github.com/Jaws-Platform/core"
  version "0.39.0"
  license "MIT"

  keg_only "the jaws command must be selected explicitly when JAWS V1 is installed"

  depends_on :macos

  on_arm do
    url "https://github.com/Jaws-Platform/core/releases/download/v0.39.0/jaws-core-v0.39.0-darwin-arm64.tar.gz"
    sha256 "f25dc5197fec90755b34465fc928e88f604f8df76796b885819bc14e30018ba7"
  end

  on_intel do
    url "https://github.com/Jaws-Platform/core/releases/download/v0.39.0/jaws-core-v0.39.0-darwin-amd64.tar.gz"
    sha256 "0a852308e5b7c7636ca4b8297cfc56e27baa0bb00ab13ea5d6c70f986c848dc9"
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
