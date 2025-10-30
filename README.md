# VS Code Config

My VS Code settings for syncing between Mac and WSL.

## Install

**macOS:**
```bash
cp settings.json ~/Library/Application\ Support/Code/User/settings.json
cat extensions.txt | xargs -L 1 code --install-extension
```

**Linux/WSL:**
```bash
cp settings.json ~/.config/Code/User/settings.json
cat extensions.txt | xargs -L 1 code --install-extension
```

## Fonts Needed
- Fira Code: `brew install --cask font-fira-code`
- MesloLGS NF: https://github.com/romkatv/powerlevel10k#fonts
