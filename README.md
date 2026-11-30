# dotfiles

My personal macOS dotfiles.

this script backs up `.zshrc` and `.config`

## What's in here
- zsh config (starship + autosuggestions + syntax highlighting + zoxide)
- Ghostty terminal config (Carbonfox, JetBrainsMono Nerd Font, blur)
- Spaceman tiling window manager (default; 8px gaps, per-app routes)
- AeroSpace config (kept as a fallback, currently disabled)
- eza + bat aliases (icons, git status, colored `cat`, bat as man pager)
- SketchyBar config (preserved but disabled; native macOS menu bar is used)
- Starship prompt
- fastfetch with custom config

## Neovim
Lives in a separate repo _(clone it separately)_

## Install
```bash
git clone git@github.com:Dachacho/dotfiles.git ~/dotfiles
cd ~/dotfiles
./install.sh
```

`install.sh` symlinks every config, including
`~/Library/Application Support/Spaceman/config.toml`. After installing Spaceman, grant it
Accessibility in System Settings → Privacy & Security → Accessibility, then press
`Arrange & start` in the setup tour.

## Dependencies
```bash
brew install aerospace starship fastfetch zoxide eza zsh-autosuggestions zsh-syntax-highlighting

brew install --cask ghostty font-jetbrains-mono-nerd-font maccy
```

Spaceman is **not** on Homebrew; see [AeroSpace vs Spaceman](#aerospace-vs-spaceman).

`bat` is installed from the GitHub release, not Homebrew: on macOS 14 (Tier 3) it has no
bottle and Homebrew tries to build `rust` -> `llvm` -> `z3` from source.

```bash
curl -fsSL https://github.com/sharkdp/bat/releases/download/v0.27.0/bat-v0.27.0-aarch64-apple-darwin.tar.gz \
  | tar -xz -C /tmp && install /tmp/bat-v0.27.0-aarch64-apple-darwin/bat ~/.local/bin/bat
```

> **Homebrew on macOS 14:** this machine is Tier 3, so any formula without a bottle builds
> from source. That is how `brew install bat` ended up compiling `rust` → `llvm` → `z3` and
> pinning the CPU. Check `brew info <formula>` first, or use a prebuilt release binary.

## Modern CLI

`ls` and `cat` are aliases. Scripts are unaffected, but interactive shells behave differently:

| Alias | Expands to |
|---|---|
| `ls` | `eza --icons --group-directories-first` |
| `ll` | `eza -l --icons --group-directories-first --git` |
| `la` | `eza -la --icons --group-directories-first --git` |
| `lt` / `ltt` | `eza --tree --level=2` / `--level=3`, with icons |
| `cat` | `bat --style=plain --paging=never` |
| `catn` | `bat --style=numbers,header --paging=never` |

`man` pages are colored through bat (`MANPAGER`), and `BAT_THEME=OneHalfDark` is the closest
built-in match to Carbonfox. Aliases only load in a new shell: `exec zsh`.

## Restoring SketchyBar
The SketchyBar config is kept in `sketchybar/` and is still symlinked by
`install.sh`, but it is intentionally not running. To switch back:

1. Install, trust and start the service:
```bash
brew tap FelixKratz/formulae
brew trust felixkratz/formulae
brew install sketchybar
brew services start sketchybar
```
2. Restore the AeroSpace integration in `.aerospace.toml`:
```toml
exec-on-workspace-change = ['/bin/bash', '-c', 'sketchybar --trigger aerospace_workspace_change FOCUSED_WORKSPACE=$AEROSPACE_FOCUSED_WORKSPACE AEROSPACE_PREV_WORKSPACE=$AEROSPACE_PREV_WORKSPACE']

[gaps]
outer.top = 40
```
3. Disable auto-hiding of the native menu bar if needed:
```bash
defaults write -g _HIHideMenuBar -bool true
killall SystemUIServer
```
4. Reload AeroSpace:
```bash
aerospace reload-config
```

## AeroSpace vs Spaceman

Spaceman is the active manager; AeroSpace is kept configured as a fallback. Only one may run
at a time.

- Spaceman: `~/Library/Application Support/Spaceman/config.toml` (symlinked to `spaceman/config.toml`)
- AeroSpace: `~/.aerospace.toml`

Current state: Spaceman automatic, AeroSpace disabled.

```bash
spaceman ctl status   # {"mode":"automatic","busy":false,"last_error":null,...}
spaceman doctor       # arrangement, anomalies, secure input, wrong placements
```

Going back to AeroSpace:

```bash
# quit Spaceman from its menu bar item, or: spaceman ctl pause
aerospace enable on
aerospace reload-config
```

Going back to Spaceman:

```bash
aerospace enable off
open /Applications/Spaceman.app
```

Spaceman is not on Homebrew (`brew install spaceman` is a different app). Install it from
`https://anoma.ly/spaceman` or:

```bash
curl -fL https://anoma.ly/spaceman/download/macos-arm64 -o /tmp/Spaceman.zip \
  && ditto -x -k /tmp/Spaceman.zip /Applications && open /Applications/Spaceman.app
```

Do not symlink the whole `Spaceman` directory: it also holds `parked-windows.json`,
`workspace-state.json` and `agent.log`.

## Adding a new config to dotfiles

1. Copy the config to dotfiles:
```bash
cp -r ~/.config/newapp ~/dotfiles/newapp
```

2. Symlink it:
```bash
rm -rf ~/.config/newapp
ln -sf ~/dotfiles/newapp ~/.config/newapp
```

3. Add to `install.sh`:
```bash
rm -rf ~/.config/newapp
ln -sf $DOTFILES/newapp ~/.config/newapp
```

4. Push:
```bash
cd ~/dotfiles
git add .
git commit -m "add newapp config"
git push
```
