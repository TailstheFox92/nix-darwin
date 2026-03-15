{ config, pkgs, ... }:

{
  nix.settings.experimental-features = [ "nix-command" "flakes" ];

  # Enables Rosetta package support when needed on Apple Silicon.
  nixpkgs.hostPlatform = "aarch64-darwin";
  nixpkgs.config.allowUnfree = true;

  programs.zsh.enable = true;

  # Required for options that now apply to a specific macOS user.
  system.primaryUser = "gfernandez";

  # No Homebrew module enabled: this config is Nix-only.

  system.defaults = {
    dock.autohide = true;
    finder.AppleShowAllExtensions = true;
    NSGlobalDomain.AppleShowAllExtensions = true;
  };

  # Required by nix-darwin. Bump only after reading release notes.
  system.stateVersion = 6;
}