# git-mr

`git-mr` is a Git plugin for managing review worktrees (GitLab merge requests and GitHub pull requests) plus separate feature-development worktrees.

## Commands

```bash
git mr 123
git mr open 123
git mr refresh 123
git mr remove 123
git mr list

git mr feature my-feature
git mr feature my-feature --base main
git mr feature open my-feature
git mr feature refresh my-feature
git mr feature remove my-feature
git mr feature list
```

## Install

System-wide:

```bash
cd git-mr-plugin
sudo make install
```

Per-user:

```bash
cd git-mr-plugin
make install-user
```

That installs:

- `bin/git-mr` to your `PATH`
- Bash completion
- Zsh completion
- Fish completion

## Feature Aliases

```bash
git config --global alias.new '!git mr feature'
git config --global alias.done '!git mr feature remove'
git config --global alias.here '!git mr feature open'
git config --global alias.sync '!git mr feature refresh'
```

Example usage:

```bash
git new my-feature
git here my-feature
git sync my-feature
git done my-feature
```

These aliases keep the feature workflow lightweight without adding another Git plugin executable.

## Notes

- Review worktrees live under `../.worktrees/<repo>/review`
- Feature worktrees live under `../.worktrees/<repo>/feature`
- Default feature base branch order:
  1. `GMR_FEATURE_BASE`
  2. remote HEAD branch
  3. current branch
  4. `main`

## Environment

- `GMR_REMOTE`
- `GMR_PROVIDER`
- `GMR_BASE_DIR`
- `GMR_EDITOR`
- `GMR_SHELL`
- `GMR_FEATURE_BASE`
