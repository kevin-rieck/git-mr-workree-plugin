function __fish_git_mr_needs_command
    set -l cmd (commandline -opc)
    if test (count $cmd) -eq 2
        return 0
    end
    return 1
end

function __fish_git_mr_using_feature
    set -l cmd (commandline -opc)
    if test (count $cmd) -ge 3; and test "$cmd[2]" = "mr"; and test "$cmd[3]" = "feature"
        return 0
    end
    return 1
end

function __fish_git_mr_branch_names
    git for-each-ref --format='%(refname:short)' refs/heads 2>/dev/null
end

complete -c git -n '__fish_git_mr_needs_command' -a mr -d 'Manage MR/PR and feature worktrees'

complete -c git -n '__fish_seen_subcommand_from mr; and __fish_git_mr_needs_command' -a 'open refresh remove rm list feature completion --help --version'
complete -c git -n '__fish_seen_subcommand_from mr completion' -a 'bash zsh fish'

complete -c git -n '__fish_git_mr_using_feature' -a 'open refresh remove list'
complete -c git -n '__fish_git_mr_using_feature' -a '(__fish_git_mr_branch_names)'
complete -c git -n '__fish_seen_subcommand_from mr feature; and __fish_prev_arg_in open refresh remove' -a '(__fish_git_mr_branch_names)'
complete -c git -n '__fish_seen_subcommand_from mr feature' -l base -r -a '(__fish_git_mr_branch_names)'

complete -c git-mr -n '__fish_use_subcommand' -a 'open refresh remove rm list feature completion --help --version'
complete -c git-mr -n '__fish_seen_subcommand_from completion' -a 'bash zsh fish'
complete -c git-mr -n '__fish_seen_subcommand_from feature' -a 'open refresh remove list'
complete -c git-mr -n '__fish_seen_subcommand_from feature' -a '(__fish_git_mr_branch_names)'
complete -c git-mr -n '__fish_seen_subcommand_from feature' -l base -r -a '(__fish_git_mr_branch_names)'
