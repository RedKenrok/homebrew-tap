# RedKenrok/tap

This repository is a Homebrew tap. A tap is a Git repository that holds extra formulae, the install recipes that Homebrew reads.

## Formulae

| Formula | Project | Description | Platforms |
| --- | --- | --- | --- |
| `uio` | [uio-coding-agent](https://github.com/RedKenrok/uio-coding-agent) | A coding agent you use from your shell. | macOS 13 or later, Linux 6.2 or later |
| `oiu` | [oiu-mlx-daemon](https://github.com/RedKenrok/oiu-mlx-daemon) | A local MLX model server for uio. | macOS 26 or later on Apple silicon |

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
