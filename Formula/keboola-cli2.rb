# Homebrew formula template for kbagent (package: keboola-cli2, binary: kbagent).
# The release workflow substitutes 1.4.4 and the per-arch {SHA256_*} and pushes
# the rendered formula to the kbagent-owned tap repo `keboola/homebrew-keboola-cli2`.
# Wraps the prebuilt PyInstaller binary — no Python required on the user's machine.
class KeboolaCli2 < Formula
  desc "AI-friendly CLI for managing Keboola projects (kbagent)"
  homepage "https://github.com/keboola/cli"
  version "1.4.4"
  license "Apache-2.0"

  on_macos do
    # Apple Silicon only (single macOS build env). Gate on arch so Intel Macs get a
    # clear error instead of a broken arm64 binary.
    on_arm do
      url "https://cli-dist.keboola.com/keboola-cli2/v1.4.4/keboola-cli2_1.4.4_darwin_arm64.zip"
      sha256 "ccf39d7b82596d21e8b6bc7522ac70cf0c96c25ba7db3436b9599e5c29c6ead8"
    end
    on_intel do
      odie "keboola-cli2 ships Apple Silicon only on macOS. Install via: uv tool install keboola-cli"
    end
  end

  on_linux do
    on_arm do
      url "https://cli-dist.keboola.com/keboola-cli2/v1.4.4/keboola-cli2_1.4.4_linux_arm64.zip"
      sha256 "30fa1d01406087ce04702569fd8a99598f2a7890527671ff8e452c44d5d9205f"
    end
    on_intel do
      url "https://cli-dist.keboola.com/keboola-cli2/v1.4.4/keboola-cli2_1.4.4_linux_amd64.zip"
      sha256 "e1517889dcb9ad67358260c55b9ba9cf87b3c2399f9a32f9e1d17f896489f27a"
    end
  end

  def install
    bin.install "kbagent"
  end

  test do
    assert_match "kbagent v#{version}", shell_output("#{bin}/kbagent --version")
  end
end
