{
  preservation = {
    enable = true;
    preserveAt."/persist" = {
      directories = [
        "/etc/NetworkManager/system-connections"
        "/etc/nixos"
        "/var/lib/bluetooth"
        "/var/lib/nixos"
      ];
      users.daniel = {
        directories = [
          ".cache/awww"
          ".local/state/wallpaper"
          ".password-store"
          ".ssh"
          ".gnupg"
          "arc"
          "bin"
          "lab"
          "src"
          "tmp"
          "vm"
        ];
      };
    };
  };
}
