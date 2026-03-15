# macOS Nix Migration (Homebrew -> Nix + Home Manager)

This directory was generated from your current Homebrew inventory.

## What this includes

- A flake-based macOS config using:
  - `nix-darwin` for system-level config
  - `home-manager` for user packages and dotfiles
- Initial package migration from your Brew formulas/casks

Files:

- `flake.nix`
- `darwin-configuration.nix`
- `home.nix`
- `brew-formulas.txt`
- `brew-casks.txt`

## 1) Install Nix (if not installed)

```bash
curl --proto '=https' --tlsv1.2 -sSfL https://install.determinate.systems/nix | sh -s -- install
```

Restart your shell after install.

## 2) Apply this config

From this directory:

```bash
cd "$HOME/nix-config"
nix run nix-darwin -- switch --flake .#Gabriels-MacBook-Air
```

## 3) Verify Home Manager packages

```bash
home-manager packages
```

## 4) Remove Homebrew packages once you are satisfied

Dry-run uninstall check:

```bash
brew leaves
brew list --cask
```

When ready:

```bash
brew remove --force $(brew leaves)
brew uninstall --cask --force $(brew list --cask)
```

Optional: uninstall Homebrew itself.

## Notes on package mapping

Most formulas were mapped directly.

Potentially unresolved or needs manual decision:

- `koekeishiya/formulae/yabai`: mapped to `pkgs.yabai` (works for many setups, validate on your machine)
- `molten-vk`: not included yet (package naming differs across nixpkgs revisions)
- `font-open-sans`: can be installed via fonts config if desired
- `microsoft-office`: no full Nix replacement
- `steam`: not available on macOS via nixpkgs in standard setups
- `the-unarchiver`: usually replaced by `unar`/`p7zip` CLI tools or App Store install
- `waterfox`: may require alternate source depending on nixpkgs channel
- `xiv-on-mac`: no standard nixpkgs package

## Common follow-up

- Add shell aliases, git settings, and dotfiles directly in `home.nix`.
- Pin `nixpkgs` to a stable release after initial migration if preferred.