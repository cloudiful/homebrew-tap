class PromptFerry < Formula
  desc "OpenAI-compatible AI gateway with peer-connected nodes"
  homepage "https://github.com/cloudiful/prompt-ferry"
  license "Apache-2.0"

  on_macos do
    depends_on arch: :arm64

    on_arm do
      url "https://github.com/cloudiful/prompt-ferry/releases/download/v1.47.6/prompt-ferry-v1.47.6-macos-arm64"
      sha256 "d090acc21e973787ce515b3068bdad6b00ac9822b0e35801c07962dbc3fde9f1"
    end
  end

  on_linux do
    depends_on arch: :x86_64

    on_intel do
      url "https://github.com/cloudiful/prompt-ferry/releases/download/v1.47.6/prompt-ferry-v1.47.6-linux-amd64"
      sha256 "3b4fc666fa9077905ed9b683da511f877f5f58f6ffc5bbf7acfa5a3cfa0339ed"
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
