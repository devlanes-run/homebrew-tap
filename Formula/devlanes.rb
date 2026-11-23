class Devlanes < Formula
  desc "Development environments in Git worktree lanes"
  homepage "https://devlanes.run"
  license "Apache-2.0"

  livecheck do
    url :stable
    strategy :github_latest
  end

  on_macos do
    on_arm do
      url "https://github.com/devlanes-run/devlanes/releases/download/v0.15.1/devlanes-0.15.1-aarch64-apple-darwin.tar.gz"
      sha256 "5fbc7db3ff15f11c4d3c286f3addf02ba516cf2cc55e1d523bd0de2984b3fed6"
    end
    on_intel do
      url "https://github.com/devlanes-run/devlanes/releases/download/v0.15.1/devlanes-0.15.1-x86_64-apple-darwin.tar.gz"
      sha256 "338adc0cc4e5fb6c44bd438d5139fa153a07ce11f2b0752f2fe4134b9d47c23a"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/devlanes-run/devlanes/releases/download/v0.15.1/devlanes-0.15.1-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "8aca2c026337cd2d8487cce9cbd69375065ff3cc4987ec9c63f9ffeb8ad7ee3a"
    end
    on_intel do
      url "https://github.com/devlanes-run/devlanes/releases/download/v0.15.1/devlanes-0.15.1-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "faa258a11f5f8a46188aae1af68100b3367947e12a9970e6bdb97b93cb2ab752"
    end
  end

  def install
    # devlanes looks for devlanes-hosts next to itself when `devlanes setup`
    # copies the helper to /usr/local/libexec, so both go into the same bin.
    bin.install "devlanes", "devlanes-hosts"
  end

  test do
    assert_match "devlanes #{version}", shell_output("#{bin}/devlanes --version")
    assert_match "build=release", shell_output("#{bin}/devlanes-hosts version")
  end
end
