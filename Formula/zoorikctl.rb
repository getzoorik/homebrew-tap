class Zoorikctl < Formula
  desc "Connect a Kubernetes cluster to Zoorik"
  homepage "https://zoorik.com"
  version "v0.11.1"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/getzoorik/zoorikctl/releases/download/v0.11.1/zoorikctl_v0.11.1_darwin_arm64.tar.gz"
      sha256 "b1dc9230a76ea2f4008923b06acef385fe75f44844eaa8af44712334c9474383"
    end
    on_intel do
      url "https://github.com/getzoorik/zoorikctl/releases/download/v0.11.1/zoorikctl_v0.11.1_darwin_amd64.tar.gz"
      sha256 "f397c6a354f5508200fcf2522f4edbf8a7bdcd485a38f7de5c5897f0f53c2515"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/getzoorik/zoorikctl/releases/download/v0.11.1/zoorikctl_v0.11.1_linux_arm64.tar.gz"
      sha256 "6439852531a628054e150e1ef60a8fe99f0424ceb6ab64b3fafddedc06285a10"
    end
    on_intel do
      url "https://github.com/getzoorik/zoorikctl/releases/download/v0.11.1/zoorikctl_v0.11.1_linux_amd64.tar.gz"
      sha256 "909a4e9e76a3751891d71f951df034c4f9a2c39c9fea743b75845dfcb57f1428"
    end
  end

  def install
    bin.install "zoorikctl"
  end

  test do
    assert_match "zoorikctl", shell_output("#{bin}/zoorikctl version")
  end
end
