class PromptFerry < Formula
  desc "OpenAI-compatible AI gateway with peer-connected nodes"
  homepage "https://github.com/cloudiful/prompt-ferry"
  license "Apache-2.0"

  on_macos do
    depends_on arch: :arm64

    on_arm do
      url "https://github.com/cloudiful/prompt-ferry/releases/download/v1.50.0/prompt-ferry-v1.50.0-macos-arm64.tar.zst"
      sha256 "81c585caeb950b6dd470b2a4fbc087b924127f5951b55885a6b76f71a0e2e396"
    end
  end

  on_linux do
    depends_on arch: :x86_64

    on_intel do
      url "https://github.com/cloudiful/prompt-ferry/releases/download/v1.50.0/prompt-ferry-v1.50.0-linux-amd64.tar.zst"
      sha256 "bc7756c1ef7cf97c671be8905345cf27c2c706833094311f821a9a6a601c3326"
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
