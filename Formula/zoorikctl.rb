class Zoorikctl < Formula
  desc "Connect a Kubernetes cluster to Zoorik"
  homepage "https://zoorik.com"
  version "v0.9.1"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/getzoorik/zoorikctl/releases/download/v0.9.1/zoorikctl_v0.9.1_darwin_arm64.tar.gz"
      sha256 "4d0e1c76e02a35ae4467f7daa838739cab9b9b2d35dedd2613f2d3eeed307e54"
    end
    on_intel do
      url "https://github.com/getzoorik/zoorikctl/releases/download/v0.9.1/zoorikctl_v0.9.1_darwin_amd64.tar.gz"
      sha256 "056f8f74404ee45f97deac62bf28cd0cdddadf87304f34a635488ffe947d29a5"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/getzoorik/zoorikctl/releases/download/v0.9.1/zoorikctl_v0.9.1_linux_arm64.tar.gz"
      sha256 "d21a59293a21d0fa2fd3eb013348f913293d4422036e539e4f40be2627f0a951"
    end
    on_intel do
      url "https://github.com/getzoorik/zoorikctl/releases/download/v0.9.1/zoorikctl_v0.9.1_linux_amd64.tar.gz"
      sha256 "00c142ccd33570d7a6c365062aa30b5a5b47f9257297b2a07c1fa84a4d58648d"
    end
  end

  def install
    bin.install "zoorikctl"
  end

  test do
    assert_match "zoorikctl", shell_output("#{bin}/zoorikctl version")
  end
end
