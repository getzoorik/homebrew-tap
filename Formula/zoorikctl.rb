class Zoorikctl < Formula
  desc "Connect a Kubernetes cluster to Zoorik"
  homepage "https://zoorik.com"
  version "v0.9.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/getzoorik/zoorikctl/releases/download/v0.9.0/zoorikctl_v0.9.0_darwin_arm64.tar.gz"
      sha256 "8efa14574456206885608fe601ea1710529e274159a9c5ca01ca303c28571ac0"
    end
    on_intel do
      url "https://github.com/getzoorik/zoorikctl/releases/download/v0.9.0/zoorikctl_v0.9.0_darwin_amd64.tar.gz"
      sha256 "8233359835bef746b0ae1038361f66ec1a0489625cfe760b09acd224d089ab7b"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/getzoorik/zoorikctl/releases/download/v0.9.0/zoorikctl_v0.9.0_linux_arm64.tar.gz"
      sha256 "e42900163b23fbd0637cabf0e3200c4f97c8ea69320ca57807672a41427dfe01"
    end
    on_intel do
      url "https://github.com/getzoorik/zoorikctl/releases/download/v0.9.0/zoorikctl_v0.9.0_linux_amd64.tar.gz"
      sha256 "b0c55fa91cc55d8edfa406ca030c05e1a3b16cf47bbceffcb22a4fbb07053492"
    end
  end

  def install
    bin.install "zoorikctl"
  end

  test do
    assert_match "zoorikctl", shell_output("#{bin}/zoorikctl version")
  end
end
