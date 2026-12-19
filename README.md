# Codeclip for Homebrew

Install on Apple silicon or on Linux with an ARM64 or x64 CPU.

```sh
brew install sidhantchadda/codeclip/codeclip
```

Set `OPENAI_API_KEY` and `ELEVENLABS_API_KEY` in your shell, then run this in your repository.

```sh
codeclip "How does login work?"
```

Open the printed `video.html` path. Local generation uses your provider accounts and sends selected code to your model provider. Provider charges apply. Use `--cheap` for standard model rates. Homebrew installs the player and Node.js automatically.

Run `brew upgrade codeclip` to update or `brew uninstall codeclip` to remove it.

## Hosted clips

The Homebrew build also includes optional hosted commands. To use a Codeclip workspace and its video allowance, sign in and explicitly select `--cloud`.

```sh
codeclip login
codeclip generate . --cloud --wait --prompt "How does login work?"
```

## Coding agents

For hosted clips, run `codeclip agents --agent codex` (or `claude` or `cursor`), then read the installed `SKILL.md`. This offline setup preserves unrelated and edited skills. Reload skills or start a new agent session.

Use `codeclip generate . --cloud --brief question.md --json --wait` for hosted automation. For local automation, omit both `--cloud` and `--wait`.

[Open-source CLI and generation options](https://github.com/sidhantchadda/codeclip) · [Website and video library](https://trycodeclip.com)
