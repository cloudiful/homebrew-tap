class PromptFerry < Formula
  desc "OpenAI-compatible AI gateway with peer-connected nodes"
  homepage "https://github.com/cloudiful/prompt-ferry"
  license "Apache-2.0"

  on_macos do
    depends_on arch: :arm64

    on_arm do
      url "https://github.com/cloudiful/prompt-ferry/releases/download/v1.47.5/prompt-ferry-v1.47.5-macos-arm64"
      sha256 "62c629d0963f0463b252e01d0d82b7bd4a6a4201cbab226d7d8190a67e9c9fd9"
    end
  end

  on_linux do
    depends_on arch: :x86_64

    on_intel do
      url "https://github.com/cloudiful/prompt-ferry/releases/download/v1.47.5/prompt-ferry-v1.47.5-linux-amd64"
      sha256 "71108dc21a8ed9ba22a57430a30ee00c4dec2cb86b4f0cbe53b190c761627ca3"
    end
  end

  livecheck do
    url :stable
    strategy :github_latest
  end

  def caveats
    if OS.linux?
      <<~EOS
        The Linux binaries require glibc 2.39 or newer.
      EOS
    end
  end

  def install
    bin.install Dir["prompt-ferry-*"].first => "prompt-ferry"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/prompt-ferry --version")
  end
end
