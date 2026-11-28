{ config, pkgs, ... }:

{
  imports = [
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

  systemd.user.tmpfiles.rules = [
    "d %h/tmp/downloads 0755 - - -"
    "d %h/tmp/screenshots 0755 - - -"
  ];

  home.username = "daniel";
  home.homeDirectory = "/home/daniel";
  home.persistence."/persist" = {
    directories = [
      # wallpaper
      ".cache/awww"
      ".local/state/wallpaper"

      # other
      ".password-store"
      ".ssh"
      ".gnupg"
      "archive"
      "blog"
      "books"
      "dotfiles"
      "inbox"
      "lab"
      "notes"
      "photos"
      "projects"
      "resources"
      "scratch"
      "scripts"
    ];
  };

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
    ycwd

    # scripts
    (callPackage ./scripts/message.nix { })
  ];

  home.stateVersion = "26.05";
}
