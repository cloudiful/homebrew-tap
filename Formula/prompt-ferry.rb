class PromptFerry < Formula
  desc "OpenAI-compatible AI gateway with peer-connected nodes"
  homepage "https://github.com/cloudiful/prompt-ferry"
  license "Apache-2.0"

  on_macos do
    depends_on arch: :arm64

    on_arm do
      url "https://github.com/cloudiful/prompt-ferry/releases/download/v1.51.0/prompt-ferry-v1.51.0-macos-arm64.tar.zst"
      sha256 "0f7726b1379543a6896aa3f6e09c68f0c52109b32a399f108630b3f1fcbf1be4"
    end
  end

  on_linux do
    depends_on arch: :x86_64

    on_intel do
      url "https://github.com/cloudiful/prompt-ferry/releases/download/v1.51.0/prompt-ferry-v1.51.0-linux-amd64.tar.zst"
      sha256 "66c9fc6b5ec526863e0d9d68d8f4de34ffeae204e074cbfcfaf67d6f2353e33d"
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
