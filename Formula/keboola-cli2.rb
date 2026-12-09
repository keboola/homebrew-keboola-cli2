# Homebrew formula template for kbagent (package: keboola-cli2, binary: kbagent).
# The release workflow substitutes 1.4.5 and the per-arch {SHA256_*} and pushes
# the rendered formula to the kbagent-owned tap repo `keboola/homebrew-keboola-cli2`.
# Wraps the prebuilt PyInstaller binary — no Python required on the user's machine.
class KeboolaCli2 < Formula
  desc "AI-friendly CLI for managing Keboola projects (kbagent)"
  homepage "https://github.com/keboola/cli"
  version "1.4.5"
  license "Apache-2.0"

  on_macos do
    # Apple Silicon only (single macOS build env). Gate on arch so Intel Macs get a
    # clear error instead of a broken arm64 binary.
    on_arm do
      url "https://cli-dist.keboola.com/keboola-cli2/v1.4.5/keboola-cli2_1.4.5_darwin_arm64.zip"
      sha256 "266b8e7d8439ff415ceb180a396f74ffe38cdfe3d5079896ca6d70172d4c0b57"
    end
    on_intel do
      odie "keboola-cli2 ships Apple Silicon only on macOS. Install via: uv tool install keboola-cli"
    end
  end

  on_linux do
    on_arm do
      url "https://cli-dist.keboola.com/keboola-cli2/v1.4.5/keboola-cli2_1.4.5_linux_arm64.zip"
      sha256 "fbea28041eb2c292e78b991554d54b171af4b6fbb8bde0fdebdc1010591a29cd"
    end
    on_intel do
      url "https://cli-dist.keboola.com/keboola-cli2/v1.4.5/keboola-cli2_1.4.5_linux_amd64.zip"
      sha256 "aa3f2c69152cde5008b407e9f5eda42d3138fd2c2560e6b213f7b4985171d52f"
    end
  end

  def install
    bin.install "kbagent"
  end

  test do
    assert_match "kbagent v#{version}", shell_output("#{bin}/kbagent --version")
  end
end
