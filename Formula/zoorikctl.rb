class Zoorikctl < Formula
  desc "Connect a Kubernetes cluster to Zoorik"
  homepage "https://zoorik.com"
  version "v0.16.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/getzoorik/zoorikctl/releases/download/v0.16.0/zoorikctl_v0.16.0_darwin_arm64.tar.gz"
      sha256 "642f70ba2009c1d0244371e480634ba0055476e1a362325fbde0a2b4b8f86bc1"
    end
    on_intel do
      url "https://github.com/getzoorik/zoorikctl/releases/download/v0.16.0/zoorikctl_v0.16.0_darwin_amd64.tar.gz"
      sha256 "c40fa65276a384353ef474a362cb539b822ff140ff77df6865bd6ee093f59a48"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/getzoorik/zoorikctl/releases/download/v0.16.0/zoorikctl_v0.16.0_linux_arm64.tar.gz"
      sha256 "5d925766a8a3e8775edea591003c7928ac999a01242d633c104bd68b61b1445e"
    end
    on_intel do
      url "https://github.com/getzoorik/zoorikctl/releases/download/v0.16.0/zoorikctl_v0.16.0_linux_amd64.tar.gz"
      sha256 "9056d7c5d1ecf219a2e57a57da487b4fb48f95a17c9a93a5448733aeda32652e"
    end
  end

  def install
    bin.install "zoorikctl"
  end

  test do
    assert_match "zoorikctl", shell_output("#{bin}/zoorikctl version")
  end
end
