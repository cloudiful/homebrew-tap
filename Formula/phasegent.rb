class Phasegent < Formula
  desc "Role-aware CLI for phase-oriented provider-backed workflows"
  homepage "https://github.com/cloudiful/phasegent"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/cloudiful/phasegent/releases/download/v2.36.0/phasegent-v2.36.0-aarch64-apple-darwin.tar.zst"
      sha256 "50276167c3dc9e667aca7672ad1a7c1615bdb1ae5fda0ff942876c299bf22baf"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/cloudiful/phasegent/releases/download/v2.36.0/phasegent-v2.36.0-x86_64-unknown-linux-musl.tar.zst"
      sha256 "48753668cceff88cd1ce2a3c4a0fe42ef71f56cc284ff0c6c0d09f69bc99e0c0"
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
