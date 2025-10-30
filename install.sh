#!/bin/bash

# Detect OS and set VS Code config path
if [[ "$OSTYPE" == "darwin"* ]]; then
    CONFIG_DIR="$HOME/Library/Application Support/Code/User"
else
    CONFIG_DIR="$HOME/.config/Code/User"
fi

echo "Installing VS Code settings to: $CONFIG_DIR"

# Backup existing settings
if [ -f "$CONFIG_DIR/settings.json" ]; then
    echo "Backing up existing settings..."
    cp "$CONFIG_DIR/settings.json" "$CONFIG_DIR/settings.json.backup"
fi

# Copy settings
cp settings.json "$CONFIG_DIR/settings.json"
echo "Settings copied!"

# Install extensions
echo "Installing extensions..."
cat extensions.txt | xargs -L 1 code --install-extension

echo "Done! Restart VS Code to apply changes."
