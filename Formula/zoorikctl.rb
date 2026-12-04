class Zoorikctl < Formula
  desc "Connect a Kubernetes cluster to Zoorik"
  homepage "https://zoorik.com"
  version "v0.8.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/getzoorik/zoorikctl/releases/download/v0.8.0/zoorikctl_v0.8.0_darwin_arm64.tar.gz"
      sha256 "60ee9edab24e6edfaabe9190934d4b2503ef0de4e1bf3d5db1c0b297757673ed"
    end
    on_intel do
      url "https://github.com/getzoorik/zoorikctl/releases/download/v0.8.0/zoorikctl_v0.8.0_darwin_amd64.tar.gz"
      sha256 "a20bf219d8694e2e8ab1684e830387cd15f620cfed7b5f2cb6d7b5fd28d643bf"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/getzoorik/zoorikctl/releases/download/v0.8.0/zoorikctl_v0.8.0_linux_arm64.tar.gz"
      sha256 "d0f28f88c7683ef8b33620d18ece8206ad5248ba46bc5bc3668fd59502982d1b"
    end
    on_intel do
      url "https://github.com/getzoorik/zoorikctl/releases/download/v0.8.0/zoorikctl_v0.8.0_linux_amd64.tar.gz"
      sha256 "f500c860def89a84d8e8712f5916c2ccd9be49810f3f244d3e90641a17ccea21"
    end
  end

  def install
    bin.install "zoorikctl"
  end

  test do
    assert_match "zoorikctl", shell_output("#{bin}/zoorikctl version")
  end
end
