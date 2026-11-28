# Dotfiles

My personal configurations for a reproducible UNIX development environment,
managed with GNU Stow

## Requirements

- Git 
- GNU Stow

## Install 

```bash
git clone https://github.com/clintonbampoe/dotfiles.git ~/.dotfiles
cd ~/.dotfiles
stow nvim zsh git tmux etc... 
```

Or link everything at once with: 
```bash
stow */
```

## Notes

- Stow refuses to overwrite existing files. If you hit a conflict, move or delete
the old file first.
- Back up your current configs before installing. 
- Take what is useful, at your own risk :)

