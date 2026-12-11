# loadenv: Load environment variables from a specified file (default: .env)
loadenv() {
    local file="${1:-.env}"

    if [[ -f $file ]]; then
        set -a
        source "$file"
        set +a
        echo "Loaded environment variables from '$file'."
    else
        echo "File '$file' not found."
    fi
}

# Zoxide + nvim
n() {
  local dir
  if [[ -z "$1" ]]; then
    # If no argument is provided, use interactive selection with fzf
    dir=$(zoxide query -l | fzf --height 40% --layout reverse --prompt="Select directory: ") || return 1
  else
    # Use zoxide to resolve the directory based on the argument
    dir=$(zoxide query --exclude "$(pwd)" -- "$1") || return 1
  fi
  cd "$dir" && nvim .
}

