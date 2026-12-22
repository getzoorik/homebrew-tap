class Zoorikctl < Formula
  desc "Connect a Kubernetes cluster to Zoorik"
  homepage "https://zoorik.com"
  version "v0.12.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/getzoorik/zoorikctl/releases/download/v0.12.0/zoorikctl_v0.12.0_darwin_arm64.tar.gz"
      sha256 "ac07270c8e388a5bd592ca5a690ac27139240a75d8a33299dde0f59f0d978de1"
    end
    on_intel do
      url "https://github.com/getzoorik/zoorikctl/releases/download/v0.12.0/zoorikctl_v0.12.0_darwin_amd64.tar.gz"
      sha256 "a32d9366334724de6e2a5b8ef08333143d4604b4de65daac5bbe1b00a1e0d7a9"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/getzoorik/zoorikctl/releases/download/v0.12.0/zoorikctl_v0.12.0_linux_arm64.tar.gz"
      sha256 "5c84a274a0455399ed10ffe120e10a1785b3fddb57c66b4cd94a4c8dbfcd62ec"
    end
    on_intel do
      url "https://github.com/getzoorik/zoorikctl/releases/download/v0.12.0/zoorikctl_v0.12.0_linux_amd64.tar.gz"
      sha256 "67046c0b66d8f164de6d556d2511f37f4312c56039eebae6b9b11899b7b28bd3"
    end
  end

  def install
    bin.install "zoorikctl"
  end

  test do
    assert_match "zoorikctl", shell_output("#{bin}/zoorikctl version")
  end
end
