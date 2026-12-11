# dotfiles

My development setup for Linux (Ubuntu) and macOS, managed with [chezmoi](https://www.chezmoi.io/). Tool versions are managed with [mise](https://mise.jdx.dev/).

## New machine

On Ubuntu, install `curl` and `git` first (`sudo apt install -y curl git`). Then:

```sh
sh -c "$(curl -fsLS https://raw.githubusercontent.com/abukix/dotfiles/main/install.sh)"
```

This installs chezmoi and asks a few questions once per machine:

- Git name and email (use a work email on a work machine).
- On Linux only: login shell, `bash` (default) or `zsh`. Only the chosen shell's config is installed. macOS always uses zsh, its default.

Then it:

1. Installs system packages: apt on Ubuntu, Homebrew on macOS.
2. Writes the dotfiles into `$HOME`.
3. Installs tool versions with mise.
4. Sets the login shell to your choice.

To switch shells later on Linux, run `chezmoi init --prompt` (asks the questions again), then `chezmoi apply`.

Every step is safe to re-run.

## What's inside

| Path | What it sets up |
|---|---|
| `home/.chezmoitemplates/shell-common.sh` | Shared by bash and zsh: mise, starship, zoxide, fzf, aliases |
| `home/dot_bashrc.tmpl` | bash (Linux, when chosen): history, completion, then the shared part |
| `home/dot_zshrc.tmpl` | zsh (macOS, or Linux when chosen): history, completion, then the shared part |
| `home/dot_gitconfig.tmpl` | git, with SSH commit signing when `~/.ssh/id_ed25519.pub` exists |
| `home/dot_tmux.conf` | tmux |
| `home/dot_config/starship.toml` | Prompt, including the current Kubernetes context and AWS profile |
| `home/dot_config/mise/config.toml` | node, python, uv, go, kubectl, helm, terraform, aws-cli |
| `home/run_*` | Install scripts that chezmoi runs on apply |

## Day to day

```sh
chezmoi edit ~/.bashrc     # or ~/.zshrc; edits the source, not the live file
chezmoi diff               # preview changes
chezmoi apply              # apply them
chezmoi update             # pull from GitHub and apply
chezmoi cd                 # open the source repo to commit and push
```

## Per-machine settings

Anything that belongs to one machine stays out of this repo:

- `~/.bashrc.local` or `~/.zshrc.local`: extra PATH entries, work tooling, secret loaders
- `~/.gitconfig.local`: work-specific git settings

No secrets, keys, or tokens go in this repo.
