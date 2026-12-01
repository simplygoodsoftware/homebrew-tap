class Pyrus < Formula
  desc "CLI for Pyrus Bundle API"
  homepage "https://pyrus.com/"
  version "0.17.0"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://pyrus.com/Binaries/pyrus-cli/0.17.0/pyrus-macos-arm64", using: :nounzip
      sha256 "1446cdc1131db56fbd22c44872df44109e9b677816424a95e636343b78fbbf57"
    end
    on_intel do
      url "https://pyrus.com/Binaries/pyrus-cli/0.17.0/pyrus-macos-x64", using: :nounzip
      sha256 "0291345dd437d6b833840418c3303337044159a91a6a776e979aee6874bca195"
    end
  end

  on_linux do
    on_arm do
      url "https://pyrus.com/Binaries/pyrus-cli/0.17.0/pyrus-linux-arm64", using: :nounzip
      sha256 "8b94282c3e3c00fe59737d6d543e617df18e095c49eb348b8e5d0fba04c6063d"
    end
    on_intel do
      url "https://pyrus.com/Binaries/pyrus-cli/0.17.0/pyrus-linux-x64", using: :nounzip
      sha256 "f4931514e76ef4c153397ed7219bd93e2f0aa952c6dbfa1e7a87898fe0cfff29"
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
