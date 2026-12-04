class Zoorikctl < Formula
  desc "Connect a Kubernetes cluster to Zoorik"
  homepage "https://zoorik.com"
  version "v0.8.1"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/getzoorik/zoorikctl/releases/download/v0.8.1/zoorikctl_v0.8.1_darwin_arm64.tar.gz"
      sha256 "3887328a1d6fb01a053eb197223f2cb3b7061bcaec6f8d7f57789662db91cd6a"
    end
    on_intel do
      url "https://github.com/getzoorik/zoorikctl/releases/download/v0.8.1/zoorikctl_v0.8.1_darwin_amd64.tar.gz"
      sha256 "9c8d9468e42438cbcf027d955e0a7c7fcdd8b95a22d792098b781dc5114613e3"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/getzoorik/zoorikctl/releases/download/v0.8.1/zoorikctl_v0.8.1_linux_arm64.tar.gz"
      sha256 "e1ae21ff407f18cb3188428e6a87925efc02f73ff2193db00078a8950aedb793"
    end
    on_intel do
      url "https://github.com/getzoorik/zoorikctl/releases/download/v0.8.1/zoorikctl_v0.8.1_linux_amd64.tar.gz"
      sha256 "1d256e8a4dcf2b3fc8640b3b5324cf4db96fe8db8aa9436df8954df1953c737c"
    end
  end

  def install
    bin.install "zoorikctl"
  end

  test do
    assert_match "zoorikctl", shell_output("#{bin}/zoorikctl version")
  end
end
