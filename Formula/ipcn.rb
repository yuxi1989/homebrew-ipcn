class Ipcn < Formula
  desc "IP/Domain geolocation & ASN lookup CLI"
  homepage "https://github.com/yuxi1989/ipcn"
  url "https://github.com/yuxi1989/ipcn/archive/refs/tags/v0.2.12.tar.gz"
  sha256 "c3a184264c7da4e67f71c849f57b552a43c30b78c3c8a432965f8557622ce3e0"
  license "MIT"

  depends_on "jq"

  def install
    bin.install "ipcn"
    bash_completion.install "completions/ipcn.bash" => "ipcn"
    zsh_completion.install "completions/_ipcn"
  end

  test do
    assert_predicate bin/"ipcn", :exist?
    assert_predicate bin/"ipcn", :executable?
  end
end
