# Generated with JReleaser 1.26.0 at 2026-12-07T22:22:09.034873074Z

class Tpf < Formula
  desc "Verify and deploy immutable TPF Releases"
  homepage "https://pipelineframework.org"
  version "26.12.4"
  license "Apache-2.0"

  if OS.linux? && Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
    url "https://github.com/The-Pipeline-Framework/pipelineframework-cli/releases/download/v26.12.4/tpf-26.12.4-linux-aarch_64.zip"
    sha256 "ecfa6031aa97e312a4bc67e55e918d7aefd237b7b4cc98a910d89604da84c169"
  end
  if OS.linux? && Hardware::CPU.intel?
    url "https://github.com/The-Pipeline-Framework/pipelineframework-cli/releases/download/v26.12.4/tpf-26.12.4-linux-x86_64.zip"
    sha256 "b70261261855ce7f152b4d847647c0ef84c2b45f6fc4e3d21ce7c4e5245b2c3c"
  end
  if OS.mac? && Hardware::CPU.arm?
    url "https://github.com/The-Pipeline-Framework/pipelineframework-cli/releases/download/v26.12.4/tpf-26.12.4-osx-aarch_64.zip"
    sha256 "ca4a6a6c3897cfd5d335da4bc1bb9704ac757140e5529cbd5454420dd806cca7"
  end


  def install
    libexec.install Dir["*"]
    bin.install_symlink "#{libexec}/bin/tpf" => "tpf"
  end

  test do
    output = shell_output("#{bin}/tpf --version")
    assert_match "26.12.4", output
  end
end
