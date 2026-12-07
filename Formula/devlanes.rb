class Devlanes < Formula
  desc "Run your dev stack per Git worktree and open it on localhost"
  homepage "https://devlanes.run"
  license "Apache-2.0"

  livecheck do
    url :stable
    strategy :github_latest
  end

  on_macos do
    on_arm do
      url "https://github.com/devlanes-run/devlanes/releases/download/v0.18.0/devlanes-0.18.0-aarch64-apple-darwin.tar.gz"
      sha256 "11382ed1d8a74c70dfa4a2a6ef42dd2209bed486647f39037b5b48d7f6f521a0"
    end
    on_intel do
      url "https://github.com/devlanes-run/devlanes/releases/download/v0.18.0/devlanes-0.18.0-x86_64-apple-darwin.tar.gz"
      sha256 "644bf04b6e257fc2efddbd5d0f6c021e5328d12dc720fb4f99e4028a98ab89f6"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/devlanes-run/devlanes/releases/download/v0.18.0/devlanes-0.18.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "21cd3d9c569c8194a36f10fdad95ea6a693d8b6c9d8fb68719803f1760beebd9"
    end
    on_intel do
      url "https://github.com/devlanes-run/devlanes/releases/download/v0.18.0/devlanes-0.18.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "d14ec8efc4dba18999fb88a981e8e9f4ac3958819523de40e1029d0d597aa2b7"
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
