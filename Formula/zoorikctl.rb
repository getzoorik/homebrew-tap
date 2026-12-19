class Zoorikctl < Formula
  desc "Connect a Kubernetes cluster to Zoorik"
  homepage "https://zoorik.com"
  version "v0.10.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/getzoorik/zoorikctl/releases/download/v0.10.0/zoorikctl_v0.10.0_darwin_arm64.tar.gz"
      sha256 "ed0a0b3c4527754ae9d054adc24e6311d402646339304c56f2897b3b70721bc1"
    end
    on_intel do
      url "https://github.com/getzoorik/zoorikctl/releases/download/v0.10.0/zoorikctl_v0.10.0_darwin_amd64.tar.gz"
      sha256 "42c072b22c149fa3b9e22bbd6a7f6bb94893f24ca24ee3a3d7a3a914d65d24b7"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/getzoorik/zoorikctl/releases/download/v0.10.0/zoorikctl_v0.10.0_linux_arm64.tar.gz"
      sha256 "b255ee4afa22bfa3719c420dbf803763ac96882f3af6b918d0947ade96da1559"
    end
    on_intel do
      url "https://github.com/getzoorik/zoorikctl/releases/download/v0.10.0/zoorikctl_v0.10.0_linux_amd64.tar.gz"
      sha256 "6211e42831057d6d956c1dfd1cc9aa429a4c802dab62f37fe426d172fba6a93a"
    end
  end

  def install
    bin.install "zoorikctl"
  end

  test do
    assert_match "zoorikctl", shell_output("#{bin}/zoorikctl version")
  end
end
