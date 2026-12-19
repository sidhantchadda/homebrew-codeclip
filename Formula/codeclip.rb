class Codeclip < Formula
  desc "Turn code into narrated videos"
  homepage "https://trycodeclip.com"
  version "0.1.17"
  license "MIT"

  depends_on "node@24"

  on_macos do
    depends_on arch: :arm64
    url "https://github.com/sidhantchadda/homebrew-codeclip/releases/download/v0.1.17/codeclip-macos-arm64.tar.gz"
    sha256 "bc7223e7a045a7bd4cf699db1e58282e4379f405fabeec04abf898c2c3492946"
  end

  on_linux do
    on_arm do
      url "https://github.com/sidhantchadda/homebrew-codeclip/releases/download/v0.1.17/codeclip-linux-arm64.tar.gz"
      sha256 "b393b8aec266a7839ffbd11a1d9538f8458e537b3b38f76d81616f528c1cd339"
    end
    on_intel do
      url "https://github.com/sidhantchadda/homebrew-codeclip/releases/download/v0.1.17/codeclip-linux-x64.tar.gz"
      sha256 "70d063e756f4a7c3563d8a1fa77500ae08440171bbd3aa5ca9d472403b60d2a5"
    end
  end

  def install
    (libexec/"codeclip").install "codeclip", "visuals"
    (bin/"codeclip").write_env_script libexec/"codeclip/codeclip", PATH: "#{Formula["node@24"].opt_bin}:$PATH"
    doc.install "THIRD_PARTY.md"
  end

  def caveats
    <<~EOS
      Local generation uses OPENAI_API_KEY and ELEVENLABS_API_KEY. Provider charges apply.
        codeclip "How does login work?"

      For hosted clips, use codeclip login and codeclip generate . --cloud --wait.
      Coding agents should run codeclip check-update --json before generation.
      Set up or refresh the hosted skill with codeclip agents --agent codex
      (or claude or cursor), then read the installed SKILL.md.
    EOS
  end

  test do
    assert_match "codeclip #{version}", shell_output("#{bin}/codeclip --version")
    assert_match "--agents", shell_output("#{bin}/codeclip --help")
    assert_match "--cloud", shell_output("#{bin}/codeclip generate --help")
    system Formula["node@24"].opt_bin/"node", libexec/"codeclip/visuals/local.mjs", "prepare", testpath/"player"
    assert_path_exists testpath/"player/experiments/gsap/main.ts"
  end
end
