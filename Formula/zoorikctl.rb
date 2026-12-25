class Zoorikctl < Formula
  desc "Connect a Kubernetes cluster to Zoorik"
  homepage "https://zoorik.com"
  version "v0.13.1"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/getzoorik/zoorikctl/releases/download/v0.13.1/zoorikctl_v0.13.1_darwin_arm64.tar.gz"
      sha256 "3fb5b97685a47f1abec49f5b5697b86230a8874a1142ab36d4badd6e966d52f2"
    end
    on_intel do
      url "https://github.com/getzoorik/zoorikctl/releases/download/v0.13.1/zoorikctl_v0.13.1_darwin_amd64.tar.gz"
      sha256 "191044b4c5e223c3622c850422dba67d0154611cd7f51bf3ab324cf22e245efc"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/getzoorik/zoorikctl/releases/download/v0.13.1/zoorikctl_v0.13.1_linux_arm64.tar.gz"
      sha256 "aefca23412b99d1e541408db7786e67e8b7338144ead3a58e9b4bc0912d0bd99"
    end
    on_intel do
      url "https://github.com/getzoorik/zoorikctl/releases/download/v0.13.1/zoorikctl_v0.13.1_linux_amd64.tar.gz"
      sha256 "3f2aca480ff87262052828dd31159eca40bc0405722a0e2ea1f28ee1a8f481af"
    end
  end

  def install
    bin.install "zoorikctl"
  end

  test do
    assert_match "zoorikctl", shell_output("#{bin}/zoorikctl version")
  end
end
