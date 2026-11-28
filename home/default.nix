{ config, pkgs, ... }:

{
  imports = [
    ./backup.nix
    ./foot.nix
    ./git.nix
    ./github.nix
    ./gpg.nix
    ./niri.nix
    ./waybar.nix
    ./shell.nix
    ./helix.nix
    ./wallpaper
  ];

  home.username = "daniel";
  home.homeDirectory = "/home/daniel";

  home.packages = with pkgs; [
    # gui
    hack-font
    phinger-cursors

    # browser
    ungoogled-chromium

    # utility
    ddcutil
    fastfetch
    pass
    restic
    ycwd

    # scripts
    (callPackage ./scripts/message.nix { })
  ];

  home.stateVersion = "26.05";
}
