class Zoorikctl < Formula
  desc "Connect a Kubernetes cluster to Zoorik"
  homepage "https://zoorik.com"
  version "v0.15.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/getzoorik/zoorikctl/releases/download/v0.15.0/zoorikctl_v0.15.0_darwin_arm64.tar.gz"
      sha256 "0e4037532202bf398dcdad17573f6483f340cc70f840773580ddcc2d413efc53"
    end
    on_intel do
      url "https://github.com/getzoorik/zoorikctl/releases/download/v0.15.0/zoorikctl_v0.15.0_darwin_amd64.tar.gz"
      sha256 "2197282bbfc2beb17313a360598aca45241eb580889734735acc8f08183747ae"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/getzoorik/zoorikctl/releases/download/v0.15.0/zoorikctl_v0.15.0_linux_arm64.tar.gz"
      sha256 "1d3cf7aa0401a059ced38dab14911338221e3b53323ae99235eab747d1fca994"
    end
    on_intel do
      url "https://github.com/getzoorik/zoorikctl/releases/download/v0.15.0/zoorikctl_v0.15.0_linux_amd64.tar.gz"
      sha256 "22490793180d888710a71b0338d4b788bceb29aafe58f17096281dc514c8968a"
    end
  end

  def install
    bin.install "zoorikctl"
  end

  test do
    assert_match "zoorikctl", shell_output("#{bin}/zoorikctl version")
  end
end
