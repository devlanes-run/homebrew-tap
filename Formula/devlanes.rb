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
      url "https://github.com/devlanes-run/devlanes/releases/download/v0.16.0/devlanes-0.16.0-aarch64-apple-darwin.tar.gz"
      sha256 "db2da10a1add4a9b2275c20001957db73d15c1ca083e4ae2afe0fe65e2d9b0dd"
    end
    on_intel do
      url "https://github.com/devlanes-run/devlanes/releases/download/v0.16.0/devlanes-0.16.0-x86_64-apple-darwin.tar.gz"
      sha256 "f9be469f218e4c07937c878101ccf3017680c9976b92efefc7ef6523997a8f0c"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/devlanes-run/devlanes/releases/download/v0.16.0/devlanes-0.16.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "fbc2604a38e794f70f03e347ce043b0b686bd3fd6348ea2bf1f2dc53709fe45d"
    end
    on_intel do
      url "https://github.com/devlanes-run/devlanes/releases/download/v0.16.0/devlanes-0.16.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "bfefde91b2d230555413ac9a786ac0f95b6c3f33153ad9a6feca2b19788b77dd"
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
