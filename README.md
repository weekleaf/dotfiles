# dotfiles

Personal configuration for Linux and macOS.

## Layout

- Dotfiles that live directly in `$HOME` are stored flat at the repository root, such as `.tmux.conf`.
- Configuration directories for `~/.config` are stored at the root under the same name, such as `nvim/`, `ghostty/`, and `fish/`.
- `AGENTS.md` is shared agent instructions; `CLAUDE.md` and `GEMINI.md` are repository symlinks to it. Shared skills live in `skills/`.
- `karabiner.json` is kept as a reference copy and is not managed by the deploy script.

## Deploy

Clone with submodules so `ghostty/shaders` is populated, then run:

```sh
./deploy.sh
```

The script reads `MANIFEST` and symlinks each entry into `$HOME`. Each line has the form:

```
source|operation|destination directory
```

The link target is `$HOME/<destination directory>/<source>`, and an empty destination directory means `$HOME`. Only `symlink` is supported.

If a destination is already a symlink, it is skipped with a warning. If it exists but is not a symlink, the script exits with an error so it can be handled manually.
