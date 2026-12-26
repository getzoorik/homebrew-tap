class Zoorikctl < Formula
  desc "Connect a Kubernetes cluster to Zoorik"
  homepage "https://zoorik.com"
  version "v0.14.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/getzoorik/zoorikctl/releases/download/v0.14.0/zoorikctl_v0.14.0_darwin_arm64.tar.gz"
      sha256 "2bfe4be25ea78acce94be3ff8820b05467969b47cfaf0048bc597b6454168293"
    end
    on_intel do
      url "https://github.com/getzoorik/zoorikctl/releases/download/v0.14.0/zoorikctl_v0.14.0_darwin_amd64.tar.gz"
      sha256 "268f8a8933e0584e815c4edb995fd84dba9b12b512f04b2ec9d8e0cfd02cb557"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/getzoorik/zoorikctl/releases/download/v0.14.0/zoorikctl_v0.14.0_linux_arm64.tar.gz"
      sha256 "b643b5fd56b484c5d60443990f4a5f8fb779434dc2afccf68beb23e9c5e56d95"
    end
    on_intel do
      url "https://github.com/getzoorik/zoorikctl/releases/download/v0.14.0/zoorikctl_v0.14.0_linux_amd64.tar.gz"
      sha256 "1872152cd051483ed5ecd44f25c90ee5069278195159289c5ed5fbf53e44b1c3"
    end
  end

  def install
    bin.install "zoorikctl"
  end

  test do
    assert_match "zoorikctl", shell_output("#{bin}/zoorikctl version")
  end
end
