# Interactive git branch delete (fzf picker, TAB = multi-select)
gbd() {
  if ! git rev-parse --is-inside-work-tree &>/dev/null; then
    echo "Not inside a git repository."
    return 1
  fi

  if ! command -v fzf &>/dev/null; then
    echo "gbd requires fzf. Install it: https://github.com/junegunn/fzf"
    return 1
  fi

  local current_branch
  current_branch=$(git branch --show-current)

  local branches
  branches=$(git branch --format='%(refname:short)' | grep -vFx "$current_branch")

  if [[ -z "$branches" ]]; then
    echo "No other local branches to delete."
    return 0
  fi

  local selected
  selected=$(echo "$branches" | fzf --multi \
    --header "current: ${current_branch} | TAB select, ENTER confirm, ESC cancel" \
    --preview 'git log --oneline --graph --color=always -n 10 {}' \
    --preview-window=right:60%)

  if [[ -z "$selected" ]]; then
    echo "No branches selected. Aborting."
    return 0
  fi

  echo "About to delete:"
  echo "$selected"
  echo
  read "confirm?Proceed with force delete (-D)? [y/N] "
  if [[ "$confirm" != "y" && "$confirm" != "Y" ]]; then
    echo "Aborted."
    return 0
  fi

  echo "$selected" | while IFS= read -r b; do
    git branch -D "$b"
  done
}
