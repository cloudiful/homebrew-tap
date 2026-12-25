class PromptFerry < Formula
  desc "OpenAI-compatible AI gateway with peer-connected nodes"
  homepage "https://github.com/cloudiful/prompt-ferry"
  license "Apache-2.0"

  on_macos do
    depends_on arch: :arm64

    on_arm do
      url "https://github.com/cloudiful/prompt-ferry/releases/download/v1.49.0/prompt-ferry-v1.49.0-macos-arm64.tar.zst"
      sha256 "95a1cc051e5703f2d15422ecd8f23a269e4867f4b1c4cee123966b6e723eac6e"
    end
  end

  on_linux do
    depends_on arch: :x86_64

    on_intel do
      url "https://github.com/cloudiful/prompt-ferry/releases/download/v1.49.0/prompt-ferry-v1.49.0-linux-amd64.tar.zst"
      sha256 "ee503eb0418ed9021b57bb1132c692dc5f9c2a820b1998a114fe261ebff77b9f"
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
    bin.install "prompt-ferry"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/prompt-ferry --version")
  end
end
