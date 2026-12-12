class Zoorikctl < Formula
  desc "Connect a Kubernetes cluster to Zoorik"
  homepage "https://zoorik.com"
  version "v0.9.4"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/getzoorik/zoorikctl/releases/download/v0.9.4/zoorikctl_v0.9.4_darwin_arm64.tar.gz"
      sha256 "b96503153c1d220744d37d08d8a3e2fc1d7d90be9f1e4d28cd80ff086822e22c"
    end
    on_intel do
      url "https://github.com/getzoorik/zoorikctl/releases/download/v0.9.4/zoorikctl_v0.9.4_darwin_amd64.tar.gz"
      sha256 "9451abf3d7a5ccc826d8bab44ed0f5ce00dd408dcf2b4fa02288ed77d9317119"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/getzoorik/zoorikctl/releases/download/v0.9.4/zoorikctl_v0.9.4_linux_arm64.tar.gz"
      sha256 "d19087cd6ba411d65c7b6deb57bd96a5a090acd0ea283fc60ace7a836ac2bf52"
    end
    on_intel do
      url "https://github.com/getzoorik/zoorikctl/releases/download/v0.9.4/zoorikctl_v0.9.4_linux_amd64.tar.gz"
      sha256 "db3ec671b30903abf665e0827fffeff981c4cd78ed53a096f277bcbc18569df0"
    end
  end

  def install
    bin.install "zoorikctl"
  end

  test do
    assert_match "zoorikctl", shell_output("#{bin}/zoorikctl version")
  end
end
