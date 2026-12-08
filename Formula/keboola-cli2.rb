# Homebrew formula template for kbagent (package: keboola-cli2, binary: kbagent).
# The release workflow substitutes 1.4.3 and the per-arch {SHA256_*} and pushes
# the rendered formula to the kbagent-owned tap repo `keboola/homebrew-keboola-cli2`.
# Wraps the prebuilt PyInstaller binary — no Python required on the user's machine.
class KeboolaCli2 < Formula
  desc "AI-friendly CLI for managing Keboola projects (kbagent)"
  homepage "https://github.com/keboola/cli"
  version "1.4.3"
  license "Apache-2.0"

  on_macos do
    # Apple Silicon only (single macOS build env). Gate on arch so Intel Macs get a
    # clear error instead of a broken arm64 binary.
    on_arm do
      url "https://cli-dist.keboola.com/keboola-cli2/v1.4.3/keboola-cli2_1.4.3_darwin_arm64.zip"
      sha256 "95b98a673ffa5a85d51980063fc2c852940c13d6fef3416ccfa45f228233ae34"
    end
    on_intel do
      odie "keboola-cli2 ships Apple Silicon only on macOS. Install via: uv tool install keboola-cli"
    end
  end

  on_linux do
    on_arm do
      url "https://cli-dist.keboola.com/keboola-cli2/v1.4.3/keboola-cli2_1.4.3_linux_arm64.zip"
      sha256 "c1a0eb296f0beecbabd2a3a59f6de2465d7d671a6398a59700d30f47f1345141"
    end
    on_intel do
      url "https://cli-dist.keboola.com/keboola-cli2/v1.4.3/keboola-cli2_1.4.3_linux_amd64.zip"
      sha256 "554f1c4daddf72e78f1fa5cb6fe19d6916e2665a650d210f6be78cb4e5578d3f"
    end
  end

  def install
    bin.install "kbagent"
  end

  test do
    assert_match "kbagent v#{version}", shell_output("#{bin}/kbagent --version")
  end
end
