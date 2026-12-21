class PromptFerry < Formula
  desc "OpenAI-compatible AI gateway with peer-connected nodes"
  homepage "https://github.com/cloudiful/prompt-ferry"
  license "Apache-2.0"

  on_macos do
    depends_on arch: :arm64

    on_arm do
      url "https://github.com/cloudiful/prompt-ferry/releases/download/v1.48.0/prompt-ferry-v1.48.0-macos-arm64"
      sha256 "5e89fdaaf7d15a5121b81c3a066c8895e69a0d57f14f4bb02ed53e52f8080d36"
    end
  end

  on_linux do
    depends_on arch: :x86_64

    on_intel do
      url "https://github.com/cloudiful/prompt-ferry/releases/download/v1.48.0/prompt-ferry-v1.48.0-linux-amd64"
      sha256 "1e94aba8d85bc65c99461d8aaca1e43bc7f76bacb08e977bf19592592ef277d1"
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
