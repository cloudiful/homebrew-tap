class Phasegent < Formula
  desc "Role-aware CLI for phase-oriented provider-backed workflows"
  homepage "https://github.com/cloudiful/phasegent"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/cloudiful/phasegent/releases/download/v2.37.1/phasegent-v2.37.1-aarch64-apple-darwin.tar.zst"
      sha256 "782eb4eb06d88681baad71b866d1707ca2027f605d0255824de8ddc9e88b274e"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/cloudiful/phasegent/releases/download/v2.37.1/phasegent-v2.37.1-x86_64-unknown-linux-musl.tar.zst"
      sha256 "32f8c53498f01e6e4d0e7aaf5772c3bdd53bb13b0f65ffea4f1eef88cc770dd7"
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
