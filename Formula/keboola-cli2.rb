# Homebrew formula template for kbagent (package: keboola-cli2, binary: kbagent).
# The release workflow substitutes 1.4.6 and the per-arch {SHA256_*} and pushes
# the rendered formula to the kbagent-owned tap repo `keboola/homebrew-keboola-cli2`.
# Wraps the prebuilt PyInstaller binary — no Python required on the user's machine.
class KeboolaCli2 < Formula
  desc "AI-friendly CLI for managing Keboola projects (kbagent)"
  homepage "https://github.com/keboola/cli"
  version "1.4.6"
  license "Apache-2.0"

  on_macos do
    # Apple Silicon only (single macOS build env). Gate on arch so Intel Macs get a
    # clear error instead of a broken arm64 binary.
    on_arm do
      url "https://cli-dist.keboola.com/keboola-cli2/v1.4.6/keboola-cli2_1.4.6_darwin_arm64.zip"
      sha256 "2d0d1ea24d11a7a9a5e03cb85ac0af91ad1b09ae9200496490866cecba3b1c8b"
    end
    on_intel do
      odie "keboola-cli2 ships Apple Silicon only on macOS. Install via: uv tool install keboola-cli"
    end
  end

  on_linux do
    on_arm do
      url "https://cli-dist.keboola.com/keboola-cli2/v1.4.6/keboola-cli2_1.4.6_linux_arm64.zip"
      sha256 "18331874d5be14053b0ca60b63d2eeb2c388755990e04380a6ed773127397a9c"
    end
    on_intel do
      url "https://cli-dist.keboola.com/keboola-cli2/v1.4.6/keboola-cli2_1.4.6_linux_amd64.zip"
      sha256 "d5b538a1a25ef9ed2f6bd2c693a20d05520d3b5b88a3c7d4aff077834452f3db"
    end
  end

  def install
    bin.install "kbagent"
  end

  test do
    assert_match "kbagent v#{version}", shell_output("#{bin}/kbagent --version")
  end
end
