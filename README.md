# RedKenrok/tap

This repository is a Homebrew tap. A tap is a Git repository that holds extra formulae, the install recipes that Homebrew reads.

## Formulae

| Formula | Project | Description | Platforms |
| --- | --- | --- | --- |
| `uio` | [uio-coding-agent](https://github.com/RedKenrok/uio-coding-agent) | Coding agent for your shell, with durable conversations and sandboxed commands. | macOS 26 or later on Apple silicon |
| `oiu` | [oiu-mlx-daemon](https://github.com/RedKenrok/oiu-mlx-daemon) | Local MLX model server for Apple silicon, with OpenAI and Anthropic compatible endpoints. | macOS 26 or later on Apple silicon |

## Install

Add the tap once:

```sh
brew tap RedKenrok/tap
```

Then trust and install the programs you want:

```sh
brew trust --formula RedKenrok/tap/uio
brew install RedKenrok/tap/uio
```

```sh
brew trust --formula RedKenrok/tap/oiu
brew install RedKenrok/tap/oiu
```

Homebrew only loads formulae from a third-party tap after you trust them. `brew trust --formula` trusts only the named formula, not the whole tap.

In a `Brewfile`, `trusted: true` does the same:

```ruby
tap "RedKenrok/tap"
brew "RedKenrok/tap/uio", trusted: true
brew "RedKenrok/tap/oiu", trusted: true
```

## Updates

Do not edit the formulae by hand. `make publish` in each project generates its formula and commits it here for every final release:

- uio-coding-agent writes `Formula/uio.rb`.
- oiu-mlx-daemon writes `Formula/oiu.rb`.

The maintainer runs this command on a Mac, with a GitHub CLI sign-in that can write to this repository.
