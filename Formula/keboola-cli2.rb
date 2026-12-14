# Homebrew formula template for kbagent (package: keboola-cli2, binary: kbagent).
# The release workflow substitutes 1.4.7 and the per-arch {SHA256_*} and pushes
# the rendered formula to the kbagent-owned tap repo `keboola/homebrew-keboola-cli2`.
# Wraps the prebuilt PyInstaller binary — no Python required on the user's machine.
class KeboolaCli2 < Formula
  desc "AI-friendly CLI for managing Keboola projects (kbagent)"
  homepage "https://github.com/keboola/cli"
  version "1.4.7"
  license "Apache-2.0"

  on_macos do
    # Apple Silicon only (single macOS build env). Gate on arch so Intel Macs get a
    # clear error instead of a broken arm64 binary.
    on_arm do
      url "https://cli-dist.keboola.com/keboola-cli2/v1.4.7/keboola-cli2_1.4.7_darwin_arm64.zip"
      sha256 "52ed5a6d41e906f75a5f08a84b9d11f55bd2b035c240c4648bb61521ca6640f9"
    end
    on_intel do
      odie "keboola-cli2 ships Apple Silicon only on macOS. Install via: uv tool install keboola-cli"
    end
  end

  on_linux do
    on_arm do
      url "https://cli-dist.keboola.com/keboola-cli2/v1.4.7/keboola-cli2_1.4.7_linux_arm64.zip"
      sha256 "e2ae24451b162df6d96f22c273adca1d72eadab56575b64b032524dcfa2c460e"
    end
    on_intel do
      url "https://cli-dist.keboola.com/keboola-cli2/v1.4.7/keboola-cli2_1.4.7_linux_amd64.zip"
      sha256 "57f74411f9b6311f770460fb549b54c425dca1d4c5e94662235de04296e857ea"
    end
  end

  def install
    bin.install "kbagent"
  end

  test do
    assert_match "kbagent v#{version}", shell_output("#{bin}/kbagent --version")
  end
end
