class Zoorikctl < Formula
  desc "Connect a Kubernetes cluster to Zoorik"
  homepage "https://zoorik.com"
  version "v0.16.1"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/getzoorik/zoorikctl/releases/download/v0.16.1/zoorikctl_v0.16.1_darwin_arm64.tar.gz"
      sha256 "fffffc06f27ca1a70fdaafdaf46f30f70e0344e6fa4685b0d0a8e18a3d420990"
    end
    on_intel do
      url "https://github.com/getzoorik/zoorikctl/releases/download/v0.16.1/zoorikctl_v0.16.1_darwin_amd64.tar.gz"
      sha256 "adf41362fc549ea84aba063cd5c952a8e8565b502cccebdb79cce9039dea2255"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/getzoorik/zoorikctl/releases/download/v0.16.1/zoorikctl_v0.16.1_linux_arm64.tar.gz"
      sha256 "f7e23408f4da4ddc71f1773876fbbe546d8f3dbce2508147d261ced84cda8641"
    end
    on_intel do
      url "https://github.com/getzoorik/zoorikctl/releases/download/v0.16.1/zoorikctl_v0.16.1_linux_amd64.tar.gz"
      sha256 "200efcfd63edd2dc95284cbbb71086ec75e27c911436af09abcda9f8eccb460c"
    end
  end

  def install
    bin.install "zoorikctl"
  end

  test do
    assert_match "zoorikctl", shell_output("#{bin}/zoorikctl version")
  end
end
