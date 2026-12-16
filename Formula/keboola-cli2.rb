# Homebrew formula template for kbagent (package: keboola-cli2, binary: kbagent).
# The release workflow substitutes 1.4.8 and the per-arch {SHA256_*} and pushes
# the rendered formula to the kbagent-owned tap repo `keboola/homebrew-keboola-cli2`.
# Wraps the prebuilt PyInstaller binary — no Python required on the user's machine.
class KeboolaCli2 < Formula
  desc "AI-friendly CLI for managing Keboola projects (kbagent)"
  homepage "https://github.com/keboola/cli"
  version "1.4.8"
  license "Apache-2.0"

  on_macos do
    # Apple Silicon only (single macOS build env). Gate on arch so Intel Macs get a
    # clear error instead of a broken arm64 binary.
    on_arm do
      url "https://cli-dist.keboola.com/keboola-cli2/v1.4.8/keboola-cli2_1.4.8_darwin_arm64.zip"
      sha256 "1f136b84f7eb6183e98a16e5d6eaf332408ae3d152e4e6dd11af303d4746a43c"
    end
    on_intel do
      odie "keboola-cli2 ships Apple Silicon only on macOS. Install via: uv tool install keboola-cli"
    end
  end

  on_linux do
    on_arm do
      url "https://cli-dist.keboola.com/keboola-cli2/v1.4.8/keboola-cli2_1.4.8_linux_arm64.zip"
      sha256 "c03aa230a1e526060aac3edd999e56259383f08074bc99283001deabae354fe2"
    end
    on_intel do
      url "https://cli-dist.keboola.com/keboola-cli2/v1.4.8/keboola-cli2_1.4.8_linux_amd64.zip"
      sha256 "31bc075721d7df05ba883ba4143f8212d11e75d622ad7364fa1e35ddb2d946c1"
    end
  end

  def install
    bin.install "kbagent"
  end

  test do
    assert_match "kbagent v#{version}", shell_output("#{bin}/kbagent --version")
  end
end
