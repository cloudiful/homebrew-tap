class Phasegent < Formula
  desc "Role-aware CLI for phase-oriented provider-backed workflows"
  homepage "https://github.com/cloudiful/phasegent"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/cloudiful/phasegent/releases/download/v2.35.2/phasegent-v2.35.2-aarch64-apple-darwin.tar.zst"
      sha256 "aefef5bd46aa22da5e6684d8fd645256c81cff52660d2b9b2337e71a28ce19f5"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/cloudiful/phasegent/releases/download/v2.35.2/phasegent-v2.35.2-x86_64-unknown-linux-musl.tar.zst"
      sha256 "926e21f17f896a6998c1b67743e9f5f63368fbcc35b758e55550ea6f077eae4d"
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
