# Generated with JReleaser 1.26.0 at 2026-11-11T13:02:14.515467302Z

class Tpf < Formula
  desc "Verify and deploy immutable TPF Releases"
  homepage "https://pipelineframework.org"
  version "26.11.2"
  license "Apache-2.0"

  if OS.linux? && Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
    url "https://github.com/The-Pipeline-Framework/pipelineframework-cli/releases/download/v26.11.2/tpf-26.11.2-linux-aarch_64.zip"
    sha256 "2d068737cdcd7b946f91d3e638df27d5647c9e533833b6b5f52f1eaaeac17f76"
  end
  if OS.linux? && Hardware::CPU.intel?
    url "https://github.com/The-Pipeline-Framework/pipelineframework-cli/releases/download/v26.11.2/tpf-26.11.2-linux-x86_64.zip"
    sha256 "c153eeed5fa460c0b41435c62508d9990fb4d7ae2e4c6a9ed7cf486db2ad5c34"
  end
  if OS.mac? && Hardware::CPU.arm?
    url "https://github.com/The-Pipeline-Framework/pipelineframework-cli/releases/download/v26.11.2/tpf-26.11.2-osx-aarch_64.zip"
    sha256 "229a6c3df29590cd4d157068658a3d72ebeaee69e89cfac8dca2fd1ce3a3b8c1"
  end


  def install
    libexec.install Dir["*"]
    bin.install_symlink "#{libexec}/bin/tpf" => "tpf"
  end

  test do
    output = shell_output("#{bin}/tpf --version")
    assert_match "26.11.2", output
  end
end
