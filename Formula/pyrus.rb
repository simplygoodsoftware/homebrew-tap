class Pyrus < Formula
  desc "CLI for Pyrus Bundle API"
  homepage "https://pyrus.com/"
  version "0.19.0"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://pyrus.com/Binaries/pyrus-cli/0.19.0/pyrus-macos-arm64", using: :nounzip
      sha256 "9cfa453f79e56e83aee8646e57959cab37362bf5bb36b3db44d984931ea21666"
    end
    on_intel do
      url "https://pyrus.com/Binaries/pyrus-cli/0.19.0/pyrus-macos-x64", using: :nounzip
      sha256 "150d23fc980b282ef2c6c353e1c33377e872a83ab01b71f3874132b5a3129693"
    end
  end

  on_linux do
    on_arm do
      url "https://pyrus.com/Binaries/pyrus-cli/0.19.0/pyrus-linux-arm64", using: :nounzip
      sha256 "22946667379cfa7857eaa9d882d7f7a57cfb0e3943626b84e8cab2474198ddd8"
    end
    on_intel do
      url "https://pyrus.com/Binaries/pyrus-cli/0.19.0/pyrus-linux-x64", using: :nounzip
      sha256 "a782396a3f42ab939d496c15f0eb9cfb05940edc04452c06ae4226940bc658a1"
    end
  end

  def install
    os = OS.mac? ? "macos" : "linux"
    arch = Hardware::CPU.arm? ? "arm64" : "x64"
    bin.install "pyrus-#{os}-#{arch}" => "pyrus"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/pyrus --version")
    system bin/"pyrus", "init", testpath
    assert_path_exists testpath/"AGENTS.md"
  end
end
