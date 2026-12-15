class PromptFerry < Formula
  desc "OpenAI-compatible AI gateway with peer-connected nodes"
  homepage "https://github.com/cloudiful/prompt-ferry"
  license "Apache-2.0"

  on_macos do
    depends_on arch: :arm64

    on_arm do
      url "https://github.com/cloudiful/prompt-ferry/releases/download/v1.47.1/prompt-ferry-v1.47.1-aarch64-apple-darwin"
      sha256 "43cf67bb694e7b97dda235ba97fc0f1e73a63fe95f5d2a6f9aa742ff4a1617fc"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/cloudiful/prompt-ferry/releases/download/v1.47.1/prompt-ferry-v1.47.1-aarch64-unknown-linux-gnu"
      sha256 "118e81e4c25977c3319a7cd7f8dce93800666f468d83d07d5700a2defcdcb6ba"
    end
    on_intel do
      url "https://github.com/cloudiful/prompt-ferry/releases/download/v1.47.1/prompt-ferry-v1.47.1-x86_64-unknown-linux-gnu"
      sha256 "d7181ec71dc9dd9de9fed43c308a1c984d611a446aeda2828876cfd061d242cd"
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
