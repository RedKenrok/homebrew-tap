# RedKenrok/tap

This repository is a Homebrew tap. A tap is a Git repository that holds extra formulae, the install recipes that Homebrew reads.

## Formulae

| Formula | Project | Description | Platforms |
| --- | --- | --- | --- |
| `uio` | [uio-coding-agent](https://github.com/RedKenrok/uio-coding-agent) | Coding agent for your shell, with durable conversations and sandboxed commands. | macOS 26 or later on Apple silicon |
| `oiu` | [oiu-mlx-daemon](https://github.com/RedKenrok/oiu-mlx-daemon) | Local MLX model server for Apple silicon, with OpenAI and Anthropic compatible endpoints. | macOS 26 or later on Apple silicon |

## Install

```sh
brew install RedKenrok/tap/uio
brew install RedKenrok/tap/oiu
```

Homebrew adds the tap the first time you install from it. To add the tap without installing anything, run `brew tap RedKenrok/tap`.

## Updates

Do not edit the formulae by hand. The release workflow of each project generates its formula and commits it here for every final release:

- uio-coding-agent writes `Formula/uio.rb`.
- oiu-mlx-daemon writes `Formula/oiu.rb`.

Each of these workflows needs the `HOMEBREW_TAP_TOKEN` secret in its own repository. The secret is a token that can write to this repository.
