class Zoorikctl < Formula
  desc "Connect a Kubernetes cluster to Zoorik"
  homepage "https://zoorik.com"
  version "v0.7.1"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/getzoorik/zoorikctl/releases/download/v0.7.1/zoorikctl_v0.7.1_darwin_arm64.tar.gz"
      sha256 "549daabdca266015a692574c3fd5b7c7520c9880d8db67d2ae8729853c7311d3"
    end
    on_intel do
      url "https://github.com/getzoorik/zoorikctl/releases/download/v0.7.1/zoorikctl_v0.7.1_darwin_amd64.tar.gz"
      sha256 "4c08d5fc50ad8788504769354bcf41ca53b5b4842a396a47d6b81257d13ec7d0"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/getzoorik/zoorikctl/releases/download/v0.7.1/zoorikctl_v0.7.1_linux_arm64.tar.gz"
      sha256 "3d2aa76f441bf658fd912403627ac855a70b3d4257d516d642cdcde80e4ed826"
    end
    on_intel do
      url "https://github.com/getzoorik/zoorikctl/releases/download/v0.7.1/zoorikctl_v0.7.1_linux_amd64.tar.gz"
      sha256 "61f932cdd75698d6a2e8075de3e350fd2824041756b09a7f56ef2de91fcb6548"
    end
  end

  def install
    bin.install "zoorikctl"
  end

  test do
    assert_match "zoorikctl", shell_output("#{bin}/zoorikctl version")
  end
end
