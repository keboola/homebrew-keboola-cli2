# Homebrew formula template for kbagent (package: keboola-cli2, binary: kbagent).
# The release workflow substitutes 1.4.2 and the per-arch {SHA256_*} and pushes
# the rendered formula to the kbagent-owned tap repo `keboola/homebrew-keboola-cli2`.
# Wraps the prebuilt PyInstaller binary — no Python required on the user's machine.
class KeboolaCli2 < Formula
  desc "AI-friendly CLI for managing Keboola projects (kbagent)"
  homepage "https://github.com/keboola/cli"
  version "1.4.2"
  license "Apache-2.0"

  on_macos do
    # Apple Silicon only (single macOS build env). Gate on arch so Intel Macs get a
    # clear error instead of a broken arm64 binary.
    on_arm do
      url "https://cli-dist.keboola.com/keboola-cli2/v1.4.2/keboola-cli2_1.4.2_darwin_arm64.zip"
      sha256 "79040580b4f841c6d27d7366eefd9be85032afee1d4e3f2029fa43095209a81f"
    end
    on_intel do
      odie "keboola-cli2 ships Apple Silicon only on macOS. Install via: uv tool install keboola-cli"
    end
  end

  on_linux do
    on_arm do
      url "https://cli-dist.keboola.com/keboola-cli2/v1.4.2/keboola-cli2_1.4.2_linux_arm64.zip"
      sha256 "bf76ec856af5dfc9441aee541509e223f6aadf346097d83300773f0b13adf178"
    end
    on_intel do
      url "https://cli-dist.keboola.com/keboola-cli2/v1.4.2/keboola-cli2_1.4.2_linux_amd64.zip"
      sha256 "e137d5b7a9d855dd7e62cd3b202901196c662aa0c1732b49c5be23849a244c87"
    end
  end

  def install
    bin.install "kbagent"
  end

  test do
    assert_match "kbagent v#{version}", shell_output("#{bin}/kbagent --version")
  end
end
