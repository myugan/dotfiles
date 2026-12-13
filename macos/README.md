# macOS setup

Current machine: `MacBook Air (2)`, macOS 26.5 (Tahoe), Apple Silicon.

Everything else in this repo (`templates/`, `tasks/`, `main.yml`, Ansible) is the old Manjaro Linux setup and is unrelated to this directory.

## Replicate on a fresh Mac

```sh
git clone https://github.com/myugan/dotfiles ~/dotfiles
cd ~/dotfiles
./install.sh
```

Runs everything: Xcode CLT check, Homebrew, `brew bundle` (CLI tools, fonts, apps, VS Code extensions), fonts, zsh/Oh My Zsh/Powerlevel10k, git config + GPG pinentry, nvim, AeroSpace (`../aerospace/aerospace.toml`; keymap at its top), iTerm2 profile, Obsidian vaults, macOS defaults. Existing files are backed up with a timestamp suffix, never silently overwritten.

Run it from **Terminal.app**, not iTerm2: the iTerm2 step has to quit iTerm2 to import its profile, so it skips itself inside iTerm2 (re-run `./install.sh iterm2` from Terminal.app afterwards).

No step writes an MCP config. Each run checksums every MCP file omp reads (`~/.omp/agent/mcp.json`, profile `mcp.json` files, and the Claude Code, Codex, Gemini, OpenCode, Cursor and Windsurf configs it imports) plus omp's MCP settings, before and after, and ends with `MCP config unchanged` or a diff. The `zsh` step replaces `~/.zshrc`, so it names any `export` from the old file the new one lacks (tokens MCP servers read from the environment, say); copy them back from `~/.zshrc.bak-<timestamp>`.

`./install.sh fonts` installs every font the configs use: Ioskeley Mono (TTFs in `../iterm2/fonts/`, not on Homebrew), plus the `font-jetbrains-mono-nerd-font`, `font-space-mono`, `font-space-grotesk` and `font-commissioner` casks. The `iterm2`, `obsidian` and `omp_theme` steps run it on their own, so running one of them alone leaves no font missing.

Run a subset instead of everything:

```sh
./install.sh zsh nvim        # just these steps
```

Steps, individually documented: [`../zsh/README.md`](../zsh/README.md), [`../git/README.md`](../git/README.md), [`../nvim/README.md`](../nvim/README.md), [`../iterm2/README.md`](../iterm2/README.md), [`../obsidian/README.md`](../obsidian/README.md).

`Brewfile` is generated with `brew bundle dump` and includes:
- CLI formulae (`ripgrep`, `tmux`, `helm`, `kubectl`, `terraform`, `go`, `neovim`, ...)
- Fonts: JetBrains Mono Nerd Font (terminal icons/powerline), Space Mono (terminal body font), Space Grotesk and Commissioner (Obsidian fonts)
- GUI apps installed on this machine (browsers, Office, Docker, VPN clients, etc.)
- VS Code / Cursor extensions

Not in the Brewfile (Mac App Store / Apple-signed only, install manually): Keynote, Numbers, Pages, iMovie, GarageBand, Windows App, Bear, FileZilla.

Refresh the Brewfile after installing/removing something:

```sh
brew bundle dump --file=macos/Brewfile --force
```

## System defaults worth knowing

Most of macOS is left at stock settings on this machine. The handful that are customized:

| Setting | Value |
|---|---|
| Dock tile size | `35` |
| Trackpad "Tap to click" | off |
| Trackpad three-finger drag | off |
| Bottom-right hot corner | Quick Note |

```sh
# apply the above
defaults write com.apple.dock tilesize -int 35
defaults write com.apple.AppleMultitouchTrackpad Clicking -bool false
defaults write com.apple.AppleMultitouchTrackpad TrackpadThreeFingerDrag -bool false
defaults write com.apple.dock wvous-br-corner -int 14
defaults write com.apple.dock wvous-br-modifier -int 0
killall Dock
```

Everything else (Finder, keyboard repeat rate, appearance/dark mode, natural scroll direction, menu bar items) is untouched system default — not worth scripting since a factory Mac already matches.
