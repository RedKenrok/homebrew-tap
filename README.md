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

## Release candidates

A release candidate is a test version that comes before a release. `uio` and `oiu` never install one. To get them, install `uio-rc` or `oiu-rc` instead:

```sh
brew uninstall uio
brew trust --formula RedKenrok/tap/uio-rc
brew install RedKenrok/tap/uio-rc
```

The two formulae of a project install the same program, so only one of them can be installed. `brew upgrade` moves an `-rc` formula to the next candidate, or to the final release when that is newer.

## Updates

Do not edit the formulae by hand. `make publish` in each project generates its formulae and commits them here:

- uio-coding-agent writes `Formula/uio.rb` for a final release, and `Formula/uio-rc.rb` for every release.
- oiu-mlx-daemon writes `Formula/oiu.rb` for a final release, and `Formula/oiu-rc.rb` for every release.

The maintainer runs this command on a Mac, with a GitHub CLI sign-in that can write to this repository.
