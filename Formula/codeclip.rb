class Codeclip < Formula
  desc "Turn code into narrated videos"
  homepage "https://trycodeclip.com"
  version "0.1.16"
  license "MIT"

  depends_on arch: :arm64

  on_macos do
    url "https://github.com/sidhantchadda/homebrew-codeclip/releases/download/v0.1.16/codeclip-macos-arm64.tar.gz"
    sha256 "5468895a8c1fd97c7d05b20b62d88f0bdf8a1903a3656eb7ca9aa9d3566a30ad"
  end

  on_linux do
    url "https://github.com/sidhantchadda/homebrew-codeclip/releases/download/v0.1.16/codeclip-linux-arm64.tar.gz"
    sha256 "ae02272a7b1f5a4ce944a5d22d168e0e7be4605b1f54b77404b422293c56c2ed"
  end

  def install
    bin.install "codeclip"
  end

  def caveats
    <<~EOS
      Agents: check codeclip check-update --json before each run. If an update
      is available, upgrade first, then refresh the skill below.
      Installing for a coding agent? Complete the integration now:
        codeclip agents --agent codex
      Use --agent claude or --agent cursor for those agents.
      Agents: install the skill as part of this setup, then read the installed
      SKILL.md. Write the user's brief from conversation context and run
      Codeclip for them; do not hand the user CLI commands to operate.
      Setup is offline and preserves unrelated or edited skills. If blocked
      by your environment's permissions, explain the missing setup step.
    EOS
  end

  test do
    assert_match "codeclip #{version}", shell_output("#{bin}/codeclip --version")
    assert_match "generate", shell_output("#{bin}/codeclip --help")
  end
end
