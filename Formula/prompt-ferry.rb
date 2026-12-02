class PromptFerry < Formula
  desc "OpenAI-compatible AI gateway with peer-connected nodes"
  homepage "https://github.com/cloudiful/prompt-ferry"
  license "Apache-2.0"

  on_macos do
    depends_on arch: :arm64

    on_arm do
      url "https://github.com/cloudiful/prompt-ferry/releases/download/v1.45.5/prompt-ferry-v1.45.5-aarch64-apple-darwin"
      sha256 "973433cbd623295ee2dab423e44e6c726c1928d8afe40714cda9b65ceedbb36a"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/cloudiful/prompt-ferry/releases/download/v1.45.5/prompt-ferry-v1.45.5-aarch64-unknown-linux-gnu"
      sha256 "dff24d9bc11b353a2f160d34cead08ef5801667da31b879626a2b7c85872c2fa"
    end
    on_intel do
      url "https://github.com/cloudiful/prompt-ferry/releases/download/v1.45.5/prompt-ferry-v1.45.5-x86_64-unknown-linux-gnu"
      sha256 "f70c34ab51d7a4a94124097ee526cdbf59785045fb4a24a11fcab3428c8d7013"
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
