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
    dconf
    hack-font
    phinger-cursors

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

  dconf = {
    enable = true;
    settings."org/gnome/desktop/interface".color-scheme = "prefer-dark";
  };

  home.stateVersion = "26.05";
}
