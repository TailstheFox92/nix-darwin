{ config, pkgs, ... }:

{
  home.username = "gfernandez";
  home.homeDirectory = "/Users/gfernandez";

  home.stateVersion = "25.05";

  programs.home-manager.enable = true;

  home.packages = with pkgs; [
    # Brew formulas -> Nix packages
    aria2
    cmake
    curl
    fastfetch
    ffmpeg
    fzf
    gcc
    git
    gnugrep
    libxmp
    llvm
    neovim
    ninja
    swift
    yabai
    yt-dlp

    # Brew casks with Nix equivalents
    bitwarden-desktop
    discord
    dropbox
    gimp
    github-desktop
    iina
    obsidian
    retroarch
    thunderbird
    vscode
    warp-terminal
  ];

  programs.git.enable = true;
  programs.fzf.enable = true;
  programs.zsh.enable = true;
}