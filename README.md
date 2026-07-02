# gbd

Interactive `git branch --delete` picker for zsh, using [fzf](https://github.com/junegunn/fzf).

No more `git branch` to eyeball names, then `git branch -D <paste>` one at a time.

## Requirements

- `zsh`
- `git`
- [`fzf`](https://github.com/junegunn/fzf) — `brew install fzf`

## Installation

Clone the repo and source the plugin file from your `.zshrc`:

```sh
git clone git@github.com:yothinix/gbd.git ~/.zsh-plugins/gbd
echo 'source ~/.zsh-plugins/gbd/gbd.plugin.zsh' >> ~/.zshrc
```

Or, if you use a plugin manager that supports arbitrary git plugins (zinit, antidote, etc.), point it at this repo — the file follows the `*.plugin.zsh` naming convention.

## Usage

Run `gbd` inside any git repository:

- Shows all local branches except the one you're currently on.
- `Tab` — select/deselect a branch (multi-select).
- `Enter` — confirm your selection.
- `Esc` — cancel.
- The preview pane shows the last 10 commits of the highlighted branch.
- After selecting, you'll see the list of branches and a final `y/N` prompt before anything is deleted (`git branch -D`).

## License

MIT
