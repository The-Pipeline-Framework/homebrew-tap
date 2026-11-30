# Generated with JReleaser 1.26.0 at 2026-11-30T18:23:32.922324027Z

class Tpf < Formula
  desc "Verify and deploy immutable TPF Releases"
  homepage "https://pipelineframework.org"
  version "26.11.3"
  license "Apache-2.0"

  if OS.linux? && Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
    url "https://github.com/The-Pipeline-Framework/pipelineframework-cli/releases/download/v26.11.3/tpf-26.11.3-linux-aarch_64.zip"
    sha256 "849f0eab8446c4f6e2ccf2b11a41979a91baf1be2927701a3fc7138f4ba634a4"
  end
  if OS.linux? && Hardware::CPU.intel?
    url "https://github.com/The-Pipeline-Framework/pipelineframework-cli/releases/download/v26.11.3/tpf-26.11.3-linux-x86_64.zip"
    sha256 "6b06bf2bc721e66c8bd71da8eaeafa1b9582526f3639a515f16540c4f87e6653"
  end
  if OS.mac? && Hardware::CPU.arm?
    url "https://github.com/The-Pipeline-Framework/pipelineframework-cli/releases/download/v26.11.3/tpf-26.11.3-osx-aarch_64.zip"
    sha256 "700caa7eb994f30f7343ae5754a27c0ba3374bd2fe5ef0886b9c7137601a15f8"
  end


  def install
    libexec.install Dir["*"]
    bin.install_symlink "#{libexec}/bin/tpf" => "tpf"
  end

  test do
    output = shell_output("#{bin}/tpf --version")
    assert_match "26.11.3", output
  end
end
