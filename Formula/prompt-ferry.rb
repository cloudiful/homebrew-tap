class PromptFerry < Formula
  desc "OpenAI-compatible AI gateway with peer-connected nodes"
  homepage "https://github.com/cloudiful/prompt-ferry"
  license "Apache-2.0"

  on_macos do
    depends_on arch: :arm64

    on_arm do
      url "https://github.com/cloudiful/prompt-ferry/releases/download/v1.46.0/prompt-ferry-v1.46.0-aarch64-apple-darwin"
      sha256 "b2f84ef4a03854b26eb04bfd52ed274bc2048d6df058106816b5d26b06c98419"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/cloudiful/prompt-ferry/releases/download/v1.46.0/prompt-ferry-v1.46.0-aarch64-unknown-linux-gnu"
      sha256 "84cdbc46389a108f38d096c460a029cda7d3054d474869c057afc103d9c21678"
    end
    on_intel do
      url "https://github.com/cloudiful/prompt-ferry/releases/download/v1.46.0/prompt-ferry-v1.46.0-x86_64-unknown-linux-gnu"
      sha256 "a75989b0d9ac3371bca6eaf6a6ab38cc5d6d6313d2b41efb147166c9ae91462f"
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
