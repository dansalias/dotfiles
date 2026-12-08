{ config, pkgs, ... }:

{
  imports = [
    ./backup.nix
    ./foot.nix
    ./git.nix
    ./github.nix
    ./gpg.nix
    ./helix.nix
    ./niri.nix
    ./shell.nix
    ./wallpaper
    ./waybar.nix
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
    (callPackage ./scripts/backup-secrets.nix { })
  ];

  home.stateVersion = "26.05";
}
