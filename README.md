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

## Apple Silicon compatibility notes

The initial migration included a few GUI apps that currently fail on `aarch64-darwin`
or are marked broken in nixpkgs. These were removed from `home.packages` so
`nix-darwin` can build cleanly:

- `dropbox` (not available for `aarch64-darwin`)
- `gimp` (not available for `aarch64-darwin`)
- `github-desktop` (not available for `aarch64-darwin`)
- `retroarch` (currently marked broken)
- `warp-terminal` (build failure while unpacking DMG)

If you still want these apps, install/manage them outside Nix (for example with
Homebrew casks or App Store downloads).

## Remove only Homebrew packages replaced by Nix (automated)

If you want to keep Nix packages and only remove overlapping Homebrew installs,
use this process.

1. Review formulas/casks originally inventoried for migration:

```bash
cat brew-formulas.txt
cat brew-casks.txt
```

2. Dry run: show which of those are still installed in Homebrew right now:

```bash
echo "Formulas that would be removed:" 
while IFS= read -r f; do
  [ -n "$f" ] && brew list --formula "$f" >/dev/null 2>&1 && echo "  $f"
done < brew-formulas.txt

echo "Casks that would be removed:"
while IFS= read -r c; do
  [ -n "$c" ] && brew list --cask "$c" >/dev/null 2>&1 && echo "  $c"
done < brew-casks.txt
```

3. Remove only the overlapping formulas/casks:

```bash
while IFS= read -r f; do
  [ -n "$f" ] && brew list --formula "$f" >/dev/null 2>&1 && brew uninstall --formula "$f"
done < brew-formulas.txt

while IFS= read -r c; do
  [ -n "$c" ] && brew list --cask "$c" >/dev/null 2>&1 && brew uninstall --cask "$c"
done < brew-casks.txt
```

4. Optional cleanup:

```bash
brew autoremove
brew cleanup
```

Tip: if a package appears in these files but is not actually managed by your
current Nix config, remove it from `brew-formulas.txt` / `brew-casks.txt` first.