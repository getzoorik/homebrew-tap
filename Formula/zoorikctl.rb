class Zoorikctl < Formula
  desc "Connect a Kubernetes cluster to Zoorik"
  homepage "https://zoorik.com"
  version "v0.9.3"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/getzoorik/zoorikctl/releases/download/v0.9.3/zoorikctl_v0.9.3_darwin_arm64.tar.gz"
      sha256 "c4ee49c78fcb17fc2ed42234a0b8cf8bcc45bc0b81a00b77fe81288f0eec27c6"
    end
    on_intel do
      url "https://github.com/getzoorik/zoorikctl/releases/download/v0.9.3/zoorikctl_v0.9.3_darwin_amd64.tar.gz"
      sha256 "e57a46d54d64c6cb19a73234d725d822b935e57bba6c6663685d905d84290167"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/getzoorik/zoorikctl/releases/download/v0.9.3/zoorikctl_v0.9.3_linux_arm64.tar.gz"
      sha256 "f72d08633e3cc0999842023c10fa7b35ff011da682691253475036b55931b195"
    end
    on_intel do
      url "https://github.com/getzoorik/zoorikctl/releases/download/v0.9.3/zoorikctl_v0.9.3_linux_amd64.tar.gz"
      sha256 "ebb05ff6d691b52e7cf34e84cd2ac65c08801cfa9c43eba56be4c7fa14a2e16d"
    end
  end

  def install
    bin.install "zoorikctl"
  end

  test do
    assert_match "zoorikctl", shell_output("#{bin}/zoorikctl version")
  end
end
