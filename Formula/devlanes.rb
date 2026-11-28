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
      url "https://github.com/devlanes-run/devlanes/releases/download/v0.17.0/devlanes-0.17.0-aarch64-apple-darwin.tar.gz"
      sha256 "ee69ca62ab7fe9dd41de8ba09ec443fc63b8941a63c881526df7c41c269df3de"
    end
    on_intel do
      url "https://github.com/devlanes-run/devlanes/releases/download/v0.17.0/devlanes-0.17.0-x86_64-apple-darwin.tar.gz"
      sha256 "ce5a82a2b7da6ec978dae3f71204c402d8ed420aab4043dafa2e1cde8a84e5d8"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/devlanes-run/devlanes/releases/download/v0.17.0/devlanes-0.17.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "67a4bc0ca0168dc1fdf8cfeb3929a3441d9b652b7041096bf449f0700ef12260"
    end
    on_intel do
      url "https://github.com/devlanes-run/devlanes/releases/download/v0.17.0/devlanes-0.17.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "bf4be2af0b36a00428572f3e12bd1bb0bc9e7cfa90621231deb2aa3c15a56fca"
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
