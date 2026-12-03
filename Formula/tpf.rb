# Generated with JReleaser 1.26.0 at 2026-12-03T05:15:27.372459851Z

class Tpf < Formula
  desc "Verify and deploy immutable TPF Releases"
  homepage "https://pipelineframework.org"
  version "26.12.2"
  license "Apache-2.0"

  if OS.linux? && Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
    url "https://github.com/The-Pipeline-Framework/pipelineframework-cli/releases/download/v26.12.2/tpf-26.12.2-linux-aarch_64.zip"
    sha256 "a39b0583e9f0f8231a3ad7bf31314dcc8ebc2f82111878a8bbfbd529a04fc160"
  end
  if OS.linux? && Hardware::CPU.intel?
    url "https://github.com/The-Pipeline-Framework/pipelineframework-cli/releases/download/v26.12.2/tpf-26.12.2-linux-x86_64.zip"
    sha256 "8936a16ffa17e5dd3b926c3127a95249174052719ef1c1f299490990ee76ba76"
  end
  if OS.mac? && Hardware::CPU.arm?
    url "https://github.com/The-Pipeline-Framework/pipelineframework-cli/releases/download/v26.12.2/tpf-26.12.2-osx-aarch_64.zip"
    sha256 "10e9b0dbf53cf7bbe3225ebfc17d298037801498a178663e80e159ce9f09d1c9"
  end


  def install
    libexec.install Dir["*"]
    bin.install_symlink "#{libexec}/bin/tpf" => "tpf"
  end

  test do
    output = shell_output("#{bin}/tpf --version")
    assert_match "26.12.2", output
  end
end
