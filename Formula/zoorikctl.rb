class Zoorikctl < Formula
  desc "Connect a Kubernetes cluster to Zoorik"
  homepage "https://zoorik.com"
  version "v0.11.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/getzoorik/zoorikctl/releases/download/v0.11.0/zoorikctl_v0.11.0_darwin_arm64.tar.gz"
      sha256 "84679adcf14c236750d45949cbfd9944512b3f445c089c6132755624412ee4d2"
    end
    on_intel do
      url "https://github.com/getzoorik/zoorikctl/releases/download/v0.11.0/zoorikctl_v0.11.0_darwin_amd64.tar.gz"
      sha256 "1b8e81e724a79f35b20f9cd628578b9a2aa58dca6bc2038dfedfb698aa50815a"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/getzoorik/zoorikctl/releases/download/v0.11.0/zoorikctl_v0.11.0_linux_arm64.tar.gz"
      sha256 "f53ff53102136dd570934da21e0e39a5c24fd08c419a82f69f5ae6e55f7797db"
    end
    on_intel do
      url "https://github.com/getzoorik/zoorikctl/releases/download/v0.11.0/zoorikctl_v0.11.0_linux_amd64.tar.gz"
      sha256 "d7b15572f72f404773c6e972c68ad34efeafa06901084a4a661fab83f3d19a02"
    end
  end

  def install
    bin.install "zoorikctl"
  end

  test do
    assert_match "zoorikctl", shell_output("#{bin}/zoorikctl version")
  end
end
