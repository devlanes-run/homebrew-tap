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
      url "https://github.com/devlanes-run/devlanes/releases/download/v0.16.1/devlanes-0.16.1-aarch64-apple-darwin.tar.gz"
      sha256 "3bfbe8d065b6cba3c79730bb55572345d1d26737b65fb35fcbcdb17292df301c"
    end
    on_intel do
      url "https://github.com/devlanes-run/devlanes/releases/download/v0.16.1/devlanes-0.16.1-x86_64-apple-darwin.tar.gz"
      sha256 "5f23305405030431d43f6ff696d2c77d8f3f2798d84d91e4ccf470c77ac00a15"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/devlanes-run/devlanes/releases/download/v0.16.1/devlanes-0.16.1-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "eab4faa571d740d0abda23a7aa4b25f6bceaae30fccf777ff649e453194568ef"
    end
    on_intel do
      url "https://github.com/devlanes-run/devlanes/releases/download/v0.16.1/devlanes-0.16.1-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "1715bdd10fd6ea955662a173b4fa9a711b473315e1888a8c9b84dfcdceb6652f"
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
