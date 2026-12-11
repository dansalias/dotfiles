{
  preservation = {
    enable = true;
    preserveAt."/persist" = {
      directories = [
        "/etc/NetworkManager/system-connections"
        "/etc/nixos"
        "/var/lib/bluetooth"
        "/var/lib/nixos"
        "/var/lib/systemd"
      ];
      files = [
        {
          file = "/etc/machine-id";
          inInitrd = true;
          how = "symlink";
        }
      ];
      users.daniel = {
        directories = [
          ".cache/awww"
          ".cache/chromium"
          ".config/chromium"
          ".local/state/wallpaper"
          ".password-store"
          ".ssh"
          ".gnupg"
          "arc"
          "lab"
          "src"
          "tmp"
          "vm"
        ];
      };
    };
  };
}
