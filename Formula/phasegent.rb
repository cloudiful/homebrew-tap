class Phasegent < Formula
  desc "Role-aware CLI for phase-oriented provider-backed workflows"
  homepage "https://github.com/cloudiful/phasegent"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/cloudiful/phasegent/releases/download/v2.38.0/phasegent-v2.38.0-aarch64-apple-darwin.tar.zst"
      sha256 "c65fa875d2771e301a7e98e8e40fd5358b817aef9682f1b6872cab79f89614e0"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/cloudiful/phasegent/releases/download/v2.38.0/phasegent-v2.38.0-x86_64-unknown-linux-musl.tar.zst"
      sha256 "3a61361af6feb6690f2c76867c104e946491e02f93c3b0048448f450b4c01953"
    end
  end

  livecheck do
    url :stable
    strategy :github_latest
  end

  def install
    bin.install "phasegent"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/phasegent --version")
  end
end
