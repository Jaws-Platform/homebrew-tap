class JawsCore < Formula
  desc "JAWS V2 Core and Beacon operator CLI"
  homepage "https://github.com/Jaws-Platform/core"
  version "0.25.1"
  license "MIT"

  keg_only "the jaws command must be selected explicitly when JAWS V1 is installed"

  depends_on :macos

  on_arm do
    url "https://github.com/Jaws-Platform/core/releases/download/v0.25.1/jaws-core-v0.25.1-darwin-arm64.tar.gz"
    sha256 "5adb4ff3b4fb304541d21de0c3f3f3f24daced93d277e11cef6266e4743e5c5e"
  end

  on_intel do
    url "https://github.com/Jaws-Platform/core/releases/download/v0.25.1/jaws-core-v0.25.1-darwin-amd64.tar.gz"
    sha256 "0229e74e9a98f5ace1112c43862e58166187eb0cae586136dee79c6bdda13b86"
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
