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
      url "https://github.com/devlanes-run/devlanes/releases/download/v0.16.2/devlanes-0.16.2-aarch64-apple-darwin.tar.gz"
      sha256 "62ebefb4245a4f151d5c79a18e0b5526e388b61cb69f189ceee6cfd925526543"
    end
    on_intel do
      url "https://github.com/devlanes-run/devlanes/releases/download/v0.16.2/devlanes-0.16.2-x86_64-apple-darwin.tar.gz"
      sha256 "b921614d409338e4ab47d51d32bf65bcfa0daf1200c73a11affd88796758ef05"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/devlanes-run/devlanes/releases/download/v0.16.2/devlanes-0.16.2-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "a273133c3abdd7f0ae27cfefc487824a33aed521120af3b36c2ba26b0f92d36a"
    end
    on_intel do
      url "https://github.com/devlanes-run/devlanes/releases/download/v0.16.2/devlanes-0.16.2-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "ebad06db41a510d9e6e5aa808266ba70ae30aa7d34e96cf72d4dc79ca56a57d2"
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
