#!/bin/bash

# ==============================================================================
# Tool Installation Script (Home Folder Edition)
# Installs: uv, fnm, fish, neovim
# Strategy: Official scripts and direct binary downloads to $HOME/.local
# ==============================================================================

set -e

# Colors for output
GREEN='\033[0;32m'
BLUE='\033[0;34m'
YELLOW='\033[1;33m'
NC='\033[0m'

echo -e "${BLUE}Starting home-folder installation of development tools...${NC}"

# Create local bin directory if it doesn't exist
mkdir -p "$HOME/.local/bin"
export PATH="$HOME/.local/bin:$PATH"

# 1. uv (Official installer defaults to ~/.local/bin)
echo -e "${YELLOW}Installing uv...${NC}"
if ! command -v uv >/dev/null 2>&1; then
    curl -LsSf https://astral.sh/uv/install.sh | INSTALLER_NO_MODIFY_PATH=1 sh
    # Ensure it's in the current path for subsequent steps if needed
    cp "$HOME/.cargo/bin/uv" "$HOME/.local/bin/uv" 2>/dev/null || true
else
    echo "uv is already installed."
fi

# 2. fnm (Fast Node Manager - installs to ~/.local/share/fnm)
echo -e "${YELLOW}Installing fnm...${NC}"
if ! command -v fnm >/dev/null 2>&1; then
    curl -fsSL https://fnm.vercel.app/install | bash -s -- --install-dir "$HOME/.local/bin" --skip-shell
else
    echo "fnm is already installed."
fi

# 3. Neovim (Official Pre-compiled Binary)
echo -e "${YELLOW}Installing Neovim...${NC}"
if ! command -v nvim >/dev/null 2>&1; then
    echo "Fetching latest official Neovim binary tarball..."
    curl -LO https://github.com/neovim/neovim/releases/latest/download/nvim-linux-x86_64.tar.gz
    
    mkdir -p "$HOME/.local/share/nvim"
    tar -xzf nvim-linux-x86_64.tar.gz -C "$HOME/.local/share/nvim" --strip-components=1
    ln -sf "$HOME/.local/share/nvim/bin/nvim" "$HOME/.local/bin/nvim"
    
    rm nvim-linux-x86_64.tar.gz
    echo "Neovim installed to $HOME/.local/bin/nvim"
    
    # Initialize NvChad immediately if we just installed nvim
    if [ ! -d "$HOME/.config/nvim" ]; then
        echo -e "${YELLOW}Installing NvChad...${NC}"
        git clone https://github.com/NvChad/starter "$HOME/.config/nvim" --depth 1
        echo "NvChad starter template cloned to ~/.config/nvim"
        
        echo -e "${YELLOW}Initializing NvChad (this may take a minute)...${NC}"
        # Headless initialization of plugins, Mason tools, and Treesitter
        "$HOME/.local/bin/nvim" --headless "+Lazy! sync" "+MasonInstallAll" "+TSUpdateSync" +qa || true
        echo "NvChad initialization complete."
    fi
else
    echo "Neovim is already installed."
fi

# 4. Bun (Official installer)
echo -e "${YELLOW}Installing Bun...${NC}"
if ! command -v bun >/dev/null 2>&1; then
    curl -fsSL https://bun.sh/install | bash
    # Link to local bin for consistency if needed, though bun script handles its own path
    ln -sf "$HOME/.bun/bin/bun" "$HOME/.local/bin/bun"
else
    echo "Bun is already installed."
fi

# 6. Ripgrep (rg)
echo -e "${YELLOW}Installing ripgrep...${NC}"
if ! command -v rg >/dev/null 2>&1; then
    VERSION=$(curl -s https://api.github.com/repos/BurntSushi/ripgrep/releases/latest | grep '"tag_name":' | sed -E 's/.*"([^"]+)".*/\1/')
    curl -LO "https://github.com/BurntSushi/ripgrep/releases/download/${VERSION}/ripgrep-${VERSION}-x86_64-unknown-linux-musl.tar.gz"
    tar -xzf "ripgrep-${VERSION}-x86_64-unknown-linux-musl.tar.gz" --strip-components=1 -C "$HOME/.local/bin" "ripgrep-${VERSION}-x86_64-unknown-linux-musl/rg"
    rm "ripgrep-${VERSION}-x86_64-unknown-linux-musl.tar.gz"
else
    echo "ripgrep is already installed."
fi

# 7. Broot
echo -e "${YELLOW}Installing broot...${NC}"
if ! command -v broot >/dev/null 2>&1; then
    VERSION=$(curl -s https://api.github.com/repos/Canop/broot/releases/latest | grep '"tag_name":' | sed -E 's/.*"v?([^"]+)".*/\1/')
    curl -LO "https://github.com/Canop/broot/releases/download/v${VERSION}/broot_${VERSION}.zip"
    unzip -j "broot_${VERSION}.zip" "x86_64-unknown-linux-gnu/broot" -d "$HOME/.local/bin"
    chmod +x "$HOME/.local/bin/broot"
    rm "broot_${VERSION}.zip"
else
    echo "broot is already installed."
fi

# 8. lf (List Files)
echo -e "${YELLOW}Installing lf...${NC}"
if ! command -v lf >/dev/null 2>&1; then
    VERSION=$(curl -s https://api.github.com/repos/gokcehan/lf/releases/latest | grep '"tag_name":' | sed -E 's/.*"([^"]+)".*/\1/')
    curl -LO "https://github.com/gokcehan/lf/releases/download/${VERSION}/lf-linux-amd64.tar.gz"
    tar -xzf lf-linux-amd64.tar.gz -C "$HOME/.local/bin" lf
    rm lf-linux-amd64.tar.gz
else
    echo "lf is already installed."
fi

# 9. GitUI
echo -e "${YELLOW}Installing GitUI...${NC}"
if ! command -v gitui >/dev/null 2>&1; then
    curl -LO https://github.com/extrawurst/gitui/releases/latest/download/gitui-linux-x86_64.tar.gz
    tar -xzf gitui-linux-x86_64.tar.gz -C "$HOME/.local/bin"
    rm gitui-linux-x86_64.tar.gz
else
    echo "GitUI is already installed."
fi

# 10. Lazygit
echo -e "${YELLOW}Installing Lazygit...${NC}"
if ! command -v lazygit >/dev/null 2>&1; then
    VERSION=$(curl -s "https://api.github.com/repos/jesseduffield/lazygit/releases/latest" | grep -Po '"tag_name": "v\K[^"]*')
    curl -Lo lazygit.tar.gz "https://github.com/jesseduffield/lazygit/releases/latest/download/lazygit_${VERSION}_Linux_x86_64.tar.gz"
    tar -xzf lazygit.tar.gz -C "$HOME/.local/bin" lazygit
    rm lazygit.tar.gz
else
    echo "Lazygit is already installed."
fi

# 11. fd (often called fdfind)
echo -e "${YELLOW}Installing fd...${NC}"
if ! command -v fd >/dev/null 2>&1; then
    VERSION=$(curl -s https://api.github.com/repos/sharkdp/fd/releases/latest | grep '"tag_name":' | sed -E 's/.*"v?([^"]+)".*/\1/')
    curl -LO "https://github.com/sharkdp/fd/releases/download/v${VERSION}/fd-v${VERSION}-x86_64-unknown-linux-musl.tar.gz"
    tar -xzf "fd-v${VERSION}-x86_64-unknown-linux-musl.tar.gz" --strip-components=1 -C "$HOME/.local/bin" "fd-v${VERSION}-x86_64-unknown-linux-musl/fd"
    # Create symlink for fdfind as requested
    ln -sf "$HOME/.local/bin/fd" "$HOME/.local/bin/fdfind"
    rm "fd-v${VERSION}-x86_64-unknown-linux-musl.tar.gz"
else
    echo "fd is already installed."
fi

# 12. yq (YAML processor)
echo -e "${YELLOW}Installing yq...${NC}"
if ! command -v yq >/dev/null 2>&1; then
    VERSION=$(curl -s https://api.github.com/repos/mikefarah/yq/releases/latest | grep '"tag_name":' | sed -E 's/.*"v?([^"]+)".*/\1/')
    curl -L "https://github.com/mikefarah/yq/releases/download/v${VERSION}/yq_linux_amd64" -o "$HOME/.local/bin/yq"
    chmod +x "$HOME/.local/bin/yq"
else
    echo "yq is already installed."
fi

# 13. Neovim Providers (Python & Node.js)
echo -e "${YELLOW}Installing Neovim providers (Python & Node.js)...${NC}"
# Python provider via uv
if command -v uv >/dev/null 2>&1; then
    echo "Installing pynvim via uv..."
    uv tool install pynvim || uv pip install pynvim --user
fi

# Node.js provider via fnm/npm
if command -v fnm >/dev/null 2>&1; then
    echo "Ensuring Node.js LTS is installed via fnm..."
    # Set fnm environment for the script
    export PATH="$HOME/.local/bin:$PATH"
    eval "$(fnm env --use-on-cd)"
    fnm install --lts
    fnm use lts-latest || fnm use 24
    echo "Installing neovim node package..."
    npm install -g neovim
fi

# 14. fzf (Official GitHub installer)
echo -e "${YELLOW}Installing fzf...${NC}"
if [ ! -d "$HOME/.fzf" ]; then
    git clone --depth 1 https://github.com/junegunn/fzf.git "$HOME/.fzf"
    # Run non-interactive install: --all enables completion and key bindings for all supported shells
    "$HOME/.fzf/install" --all
    # Ensure fzf binary is linked to ~/.local/bin if not already
    ln -sf "$HOME/.fzf/bin/fzf" "$HOME/.local/bin/fzf"
else
    echo "fzf is already installed."
fi

# 15. Fish Shell (Official Standalone Binary)
echo -e "${YELLOW}Installing Fish Shell...${NC}"
if ! command -v fish >/dev/null 2>&1; then
    echo "Fetching latest official standalone Fish binary..."
    VERSION=$(curl -s https://api.github.com/repos/fish-shell/fish-shell/releases/latest | grep '"tag_name":' | sed -E 's/.*"([^"]+)".*/\1/')
    ARCH=$(uname -m)
    
    # Map uname arch to fish binary arch naming if necessary (though usually x86_64 matches)
    URL="https://github.com/fish-shell/fish-shell/releases/download/${VERSION}/fish-${VERSION}-linux-${ARCH}.tar.xz"
    
    echo "Downloading Fish $VERSION for $ARCH..."
    curl -L "$URL" -o /tmp/fish.tar.xz
    
    mkdir -p "$HOME/.local/share/fish-standalone"
    tar -xJf /tmp/fish.tar.xz -C "$HOME/.local/share/fish-standalone"
    ln -sf "$HOME/.local/share/fish-standalone/fish" "$HOME/.local/bin/fish"
    
    rm /tmp/fish.tar.xz
    echo "Fish installed successfully to ~/.local/bin/fish"
else
    echo "Fish is already installed."
fi

# 16. quicssh-rs (SSH over QUIC)
echo -e "${YELLOW}Installing quicssh-rs...${NC}"
if ! command -v quicssh-rs >/dev/null 2>&1; then
    VERSION=$(curl -s https://api.github.com/repos/oowl/quicssh-rs/releases/latest | grep '"tag_name":' | sed -E 's/.*"v?([^"]+)".*/\1/')
    curl -L "https://github.com/oowl/quicssh-rs/releases/download/v${VERSION}/quicssh-Linux-x86_64-musl.tar.gz" -o /tmp/quicssh.tar.gz
    tar -xzf /tmp/quicssh.tar.gz -C /tmp quicssh-rs
    mv /tmp/quicssh-rs "$HOME/.local/bin/quicssh-rs"
    chmod +x "$HOME/.local/bin/quicssh-rs"
    rm /tmp/quicssh.tar.gz
else
    echo "quicssh-rs is already installed."
fi

# 17. stunclient (Stuntman)
echo -e "${YELLOW}Installing stunclient...${NC}"
if ! command -v stunclient >/dev/null 2>&1; then
    if command -v apt-get >/dev/null 2>&1; then
        echo "Installing stunclient dependencies (requires sudo)..."
        sudo apt-get update && sudo apt-get install -y libboost-all-dev libssl-dev
    fi
    TEMP_DIR=$(mktemp -d)
    git clone --depth 1 https://github.com/jselbie/stunserver.git "$TEMP_DIR"
    (cd "$TEMP_DIR" && make)
    cp "$TEMP_DIR/stunclient" "$HOME/.local/bin/stunclient"
    chmod +x "$HOME/.local/bin/stunclient"
    rm -rf "$TEMP_DIR"
else
    echo "stunclient is already installed."
fi


echo -e "${GREEN}Installation process finished!${NC}"
echo -e "${BLUE}IMPORTANT: Add the following to your .bashrc or .zshrc:${NC}"
echo -e "export PATH=\"\$HOME/.local/bin:\$PATH\""
echo -e "eval \"\$(fnm env --use-on-cd)\""
