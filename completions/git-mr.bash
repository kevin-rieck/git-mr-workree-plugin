_git_mr_branches() {
  git for-each-ref --format='%(refname:short)' refs/heads 2>/dev/null
}

_git_mr_subcommands() {
  printf '%s\n' open refresh remove rm list feature completion --help --version
}

_git_mr_feature_subcommands() {
  printf '%s\n' open refresh remove list
}

_git_mr_complete() {
  local words=()
  local cword i cur prev context

  if [[ ${COMP_WORDS[0]} == git && ${#COMP_WORDS[@]} -ge 2 && ${COMP_WORDS[1]} == mr ]]; then
    for ((i=1; i<${#COMP_WORDS[@]}; i++)); do
      words+=("${COMP_WORDS[i]}")
    done
    cword=$((COMP_CWORD - 1))
  else
    words=("${COMP_WORDS[@]}")
    cword=$COMP_CWORD
  fi

  cur="${words[cword]:-}"
  prev="${words[cword-1]:-}"
  COMPREPLY=()

  if (( cword == 1 )); then
    COMPREPLY=( $(compgen -W "$(_git_mr_subcommands)" -- "$cur") )
    return 0
  fi

  if [[ ${words[1]} == completion ]]; then
    if (( cword == 2 )); then
      COMPREPLY=( $(compgen -W "bash zsh fish" -- "$cur") )
    fi
    return 0
  fi

  if [[ ${words[1]} == feature ]]; then
    if (( cword == 2 )); then
      COMPREPLY=( $(compgen -W "$(_git_mr_feature_subcommands) $(_git_mr_branches)" -- "$cur") )
      return 0
    fi

    case "${words[2]}" in
      open|refresh|remove)
        if (( cword == 3 )); then
          COMPREPLY=( $(compgen -W "$(_git_mr_branches)" -- "$cur") )
        elif [[ $prev == --base ]]; then
          COMPREPLY=( $(compgen -W "$(_git_mr_branches)" -- "$cur") )
        else
          COMPREPLY=( $(compgen -W "--base" -- "$cur") )
        fi
        return 0
        ;;
      list)
        return 0
        ;;
      *)
        if (( cword == 2 )); then
          COMPREPLY=( $(compgen -W "$(_git_mr_feature_subcommands) $(_git_mr_branches)" -- "$cur") )
        elif (( cword == 3 )) && [[ $prev != --base ]]; then
          COMPREPLY=( $(compgen -W "--base" -- "$cur") )
        elif [[ $prev == --base ]]; then
          COMPREPLY=( $(compgen -W "$(_git_mr_branches)" -- "$cur") )
        else
          COMPREPLY=( $(compgen -W "--base" -- "$cur") )
        fi
        return 0
        ;;
    esac
  fi

  return 0
}

if declare -F __git_complete >/dev/null 2>&1; then
  __git_complete git-mr _git_mr_complete
else
  complete -F _git_mr_complete git-mr
fi
