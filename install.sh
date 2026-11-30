#!/bin/bash
DOTFILES="$HOME/dotfiles"

# Create config dir if it doesn't exist
mkdir -p ~/.config

cp ~/.zshrc ~/.zshrc.bak 2>/dev/null
cp -r ~/.config ~/.config.bak 2>/dev/null

# Remove existing files/dirs first
rm -f ~/.zshrc
rm -f ~/.aerospace.toml
rm -f ~/.config/starship.toml
rm -rf ~/.config/ghostty
rm -rf ~/.config/sketchybar
rm -rf ~/.config/fastfetch

#install
ln -sf $DOTFILES/.zshrc ~/.zshrc
ln -sf $DOTFILES/.aerospace.toml ~/.aerospace.toml
ln -sf $DOTFILES/starship.toml ~/.config/starship.toml
ln -sf $DOTFILES/ghostty ~/.config/ghostty
ln -sf $DOTFILES/sketchybar ~/.config/sketchybar
ln -sf $DOTFILES/fastfetch ~/.config/fastfetch

# Spaceman config (only config.toml; the rest of this dir is runtime state)
mkdir -p "$HOME/Library/Application Support/Spaceman"
rm -f "$HOME/Library/Application Support/Spaceman/config.toml"
ln -sf "$DOTFILES/spaceman/config.toml" "$HOME/Library/Application Support/Spaceman/config.toml"

# Make sketchybar plugins executable
chmod +x $DOTFILES/sketchybar/plugins/*.sh

echo "Done!"
