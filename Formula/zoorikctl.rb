class Zoorikctl < Formula
  desc "Connect a Kubernetes cluster to Zoorik"
  homepage "https://zoorik.com"
  version "v0.9.2"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/getzoorik/zoorikctl/releases/download/v0.9.2/zoorikctl_v0.9.2_darwin_arm64.tar.gz"
      sha256 "b31fd560820513418ed1cdcc166b5fd0ec68ae970c0919c673821ce0e810971c"
    end
    on_intel do
      url "https://github.com/getzoorik/zoorikctl/releases/download/v0.9.2/zoorikctl_v0.9.2_darwin_amd64.tar.gz"
      sha256 "610bdd6a6d7d99065e4c3c04006905a7bae0ba111fd363ac1d7927b06b044583"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/getzoorik/zoorikctl/releases/download/v0.9.2/zoorikctl_v0.9.2_linux_arm64.tar.gz"
      sha256 "97ff88dd8c0f288dd844178541e1fad32003cd0215332c613a0acd69897259ce"
    end
    on_intel do
      url "https://github.com/getzoorik/zoorikctl/releases/download/v0.9.2/zoorikctl_v0.9.2_linux_amd64.tar.gz"
      sha256 "9dead3b44ac832f8ad453ffa13a9a32761635c6a131087d9830508320b9ddb34"
    end
  end

  def install
    bin.install "zoorikctl"
  end

  test do
    assert_match "zoorikctl", shell_output("#{bin}/zoorikctl version")
  end
end
