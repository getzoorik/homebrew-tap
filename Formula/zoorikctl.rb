class Zoorikctl < Formula
  desc "Connect a Kubernetes cluster to Zoorik"
  homepage "https://zoorik.com"
  version "v0.8.2"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/getzoorik/zoorikctl/releases/download/v0.8.2/zoorikctl_v0.8.2_darwin_arm64.tar.gz"
      sha256 "09ee7453c43eee42b9e4b8859cadeff528fdcffd055ba08a3cf23ffaa94cc658"
    end
    on_intel do
      url "https://github.com/getzoorik/zoorikctl/releases/download/v0.8.2/zoorikctl_v0.8.2_darwin_amd64.tar.gz"
      sha256 "a88a8a3ba37ea8914086891989354b1cedc2fd6211adb9bbd3b84a1aeac0474a"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/getzoorik/zoorikctl/releases/download/v0.8.2/zoorikctl_v0.8.2_linux_arm64.tar.gz"
      sha256 "a698baf7e39554a9c849d18ed6cfae37f1a2dfe03d80b612edfdcd1ca8440b16"
    end
    on_intel do
      url "https://github.com/getzoorik/zoorikctl/releases/download/v0.8.2/zoorikctl_v0.8.2_linux_amd64.tar.gz"
      sha256 "1719ccb811d19b592f13cd8cb861e20a1b1c06ee59ce4a0ec43067ae12b42973"
    end
  end

  def install
    bin.install "zoorikctl"
  end

  test do
    assert_match "zoorikctl", shell_output("#{bin}/zoorikctl version")
  end
end
