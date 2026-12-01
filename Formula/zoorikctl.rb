class Zoorikctl < Formula
  desc "Connect a Kubernetes cluster to Zoorik"
  homepage "https://zoorik.com"
  version "v0.7.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/getzoorik/zoorikctl/releases/download/v0.7.0/zoorikctl_v0.7.0_darwin_arm64.tar.gz"
      sha256 "1621fd957973f1159ee8107a6d6f26df56813aa6f741683d8fd4a53e18d3212f"
    end
    on_intel do
      url "https://github.com/getzoorik/zoorikctl/releases/download/v0.7.0/zoorikctl_v0.7.0_darwin_amd64.tar.gz"
      sha256 "b07afad9358d51770b6265958bc1def073b858d636641676ee2083192b1d3179"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/getzoorik/zoorikctl/releases/download/v0.7.0/zoorikctl_v0.7.0_linux_arm64.tar.gz"
      sha256 "1f519ddb451799c140615412cb8ebc5e9644b5c96a00b41e2be63d7e49827d9d"
    end
    on_intel do
      url "https://github.com/getzoorik/zoorikctl/releases/download/v0.7.0/zoorikctl_v0.7.0_linux_amd64.tar.gz"
      sha256 "14edb7f82f01bf13cec42f6c7ec586510f9089c8f6fa1cd7c6287952336ed039"
    end
  end

  def install
    bin.install "zoorikctl"
  end

  test do
    assert_match "zoorikctl", shell_output("#{bin}/zoorikctl version")
  end
end
