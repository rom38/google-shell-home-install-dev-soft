# Project Knowledge Base

## Tool Installation (Home Directory)
All tools are configured to be installed in the user's home directory (`$HOME/.local/bin`) using official scripts and direct binaries to avoid system-wide dependencies and root access requirements.

### Installed Tools
- **uv**: Python package manager. Installed via `https://astral.sh/uv/install.sh`. Binary located in `$HOME/.local/bin/uv`.
- **fnm**: Fast Node Manager. Installed via `https://fnm.vercel.app/install`. Binary located in `$HOME/.local/bin/fnm`.
- **Neovim**: Text editor. Official pre-compiled binary from GitHub Releases. Installed to `~/.local/share/nvim` and linked to `~/.local/bin/nvim`.
- **NvChad**: Neovim configuration. Cloned to `~/.config/nvim`.
- **Bun**: JavaScript runtime and toolkit. Installed via `https://bun.sh/install`.
- **ripgrep (rg)**: Line-oriented search tool. Binary downloaded from GitHub.
- **broot**: Directory tree explorer. Binary downloaded from GitHub.
- **lf**: Terminal file manager. Binary downloaded from GitHub.
- **GitUI**: Specialized TUI client for Git (Rust).
- **Lazygit**: Simple TUI client for Git (Go).
- **fd (fdfind)**: A simple, fast and user-friendly alternative to 'find'. Binary downloaded from GitHub.
- **yq**: Portable command-line YAML processor. Binary downloaded from GitHub.
- **Neovim Providers**: `pynvim` (Python) and `neovim` (Node.js) packages installed via `uv` and `npm`.
- **fzf**: Command-line fuzzy finder. Installed via GitHub and integrated into Bash/Fish.
- **Fish Shell**: Official standalone binary from GitHub Releases. Installed to `~/.local/share/fish-standalone` and linked to `~/.local/bin/fish`.
- **quicssh-rs**: Rust implementation of SSH over QUIC. Binary located in `$HOME/.local/bin/quicssh-rs`.
- **stunclient**: STUN client from the Stuntman project. Binary located in `$HOME/.local/bin/stunclient`.

## Project Structure
- `/home/irk_cow/scripts/`: Contains utility and maintenance scripts.
  - `install_tools.sh`: The primary script for setting up the development environment.

## Environment Configuration
To use these tools, the following should be added to the shell profile (`.bashrc`, `.zshrc`, or `config.fish`):
```bash
export PATH="$HOME/.local/bin:$PATH"
export BUN_INSTALL="$HOME/.bun"
export PATH="$BUN_INSTALL/bin:$PATH"
eval "$(fnm env --use-on-cd)"
```

## Maintenance Commands
### NvChad (Headless Updates)
You can update plugins and tools without opening the Neovim UI:
- **Sync all plugins**: `nvim --headless "+Lazy! sync" +qa`
- **Install/Update Mason tools (LSP/Linters)**: `nvim --headless "+MasonInstallAll" +qa`
- **Update Treesitter parsers**: `nvim --headless "+TSUpdateSync" +qa`
- **Full Update**: `nvim --headless "+Lazy! sync" "+MasonInstallAll" "+TSUpdateSync" +qa`
