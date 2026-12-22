class Zoorikctl < Formula
  desc "Connect a Kubernetes cluster to Zoorik"
  homepage "https://zoorik.com"
  version "v0.13.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/getzoorik/zoorikctl/releases/download/v0.13.0/zoorikctl_v0.13.0_darwin_arm64.tar.gz"
      sha256 "f3430dfada3ba713bdd90fc3544688001c36f21c9675add66633f4ad284ffaf2"
    end
    on_intel do
      url "https://github.com/getzoorik/zoorikctl/releases/download/v0.13.0/zoorikctl_v0.13.0_darwin_amd64.tar.gz"
      sha256 "512b5a48e3b299515a4c44487d993fbcf3eac79b3c7ea478eb87443af8ec272c"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/getzoorik/zoorikctl/releases/download/v0.13.0/zoorikctl_v0.13.0_linux_arm64.tar.gz"
      sha256 "4be46674dcb5b3435e5399aa6fa3fcf888c3e070447e08503e63093a050de055"
    end
    on_intel do
      url "https://github.com/getzoorik/zoorikctl/releases/download/v0.13.0/zoorikctl_v0.13.0_linux_amd64.tar.gz"
      sha256 "a5fb405ee3005bcfe5162f5bc24b8932f0a7acbc127b0916bbfe979671e3dd8c"
    end
  end

  def install
    bin.install "zoorikctl"
  end

  test do
    assert_match "zoorikctl", shell_output("#{bin}/zoorikctl version")
  end
end
