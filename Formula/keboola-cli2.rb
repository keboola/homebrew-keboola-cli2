# Homebrew formula template for kbagent (package: keboola-cli2, binary: kbagent).
# The release workflow substitutes 1.5.0 and the per-arch {SHA256_*} and pushes
# the rendered formula to the kbagent-owned tap repo `keboola/homebrew-keboola-cli2`.
# Wraps the prebuilt PyInstaller binary — no Python required on the user's machine.
class KeboolaCli2 < Formula
  desc "AI-friendly CLI for managing Keboola projects (kbagent)"
  homepage "https://github.com/keboola/cli"
  version "1.5.0"
  license "Apache-2.0"

  on_macos do
    # Apple Silicon only (single macOS build env). Gate on arch so Intel Macs get a
    # clear error instead of a broken arm64 binary.
    on_arm do
      url "https://cli-dist.keboola.com/keboola-cli2/v1.5.0/keboola-cli2_1.5.0_darwin_arm64.zip"
      sha256 "a88176d26fd0ec8631d486e7c564964e8cf4710d40f570200d28fdf38b183fc9"
    end
    on_intel do
      odie "keboola-cli2 ships Apple Silicon only on macOS. Install via: uv tool install keboola-cli"
    end
  end

  on_linux do
    on_arm do
      url "https://cli-dist.keboola.com/keboola-cli2/v1.5.0/keboola-cli2_1.5.0_linux_arm64.zip"
      sha256 "3c06b7213e93e6e5f2eab476789dfe815e4cd3106c9205079ebf95b50cead00d"
    end
    on_intel do
      url "https://cli-dist.keboola.com/keboola-cli2/v1.5.0/keboola-cli2_1.5.0_linux_amd64.zip"
      sha256 "09c652d8c23eea8dd2803138a5c63117714980fe36cd7379955892b682ff4109"
    end
  end

  def install
    bin.install "kbagent"
  end

  test do
    assert_match "kbagent v#{version}", shell_output("#{bin}/kbagent --version")
  end
end
