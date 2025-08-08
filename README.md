## dotfiles-nvim

If you break your config, do this:

1. Delete your current `~/.config/nvim` folder (or move it as backup).
2. Run:
   ```sh
   git clone https://github.com/SohamDarekar/dotfiles-nvim.git ~/.config/nvim
   ```
3. Open Neovim. Plugins will auto-install via lazy.nvim.

### Important Points
- Your plugins and settings are managed in `lua/soh4m/` (core, plugins, lazy.lua).
- If plugins don't install, delete `lazy-lock.json` and restart Neovim.
- Custom keymaps and options are in `lua/soh4m/core/`.
- If you use sessions, autosave, or code runner, check their configs in `lua/soh4m/plugins/`.
- If you add new plugins, update `lua/soh4m/plugins/` and commit changes.
- If you use WakaTime, make sure your API key is set up in `~/.wakatime.cfg`.
- If you use live-server, run `:LiveServerInstall` after restoring.
- If you see errors, check for missing dependencies (like Python, node, etc.) and install them.
- Your `.gitignore` ignores swap, backup, and plugin cache files. Don't worry about those.

**This repo is your restore point. Just reclone and you're back to your setup.**
