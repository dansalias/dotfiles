{
  services.pipewire = {
    enable = true;
    wireplumber = {
      enable = true;
      extraConfig."10-config" = {
        "device.profile.priority.rules" = [
          {
            matches = [
              { "device.name" = "~alsa_card.*"; }
            ];
            actions = {
              update-props = {
                priorities = [ "output:hdmi-stereo" "output:analog-stereo" ];
              };
            };
          }
        ];
        "monitor.alsa.rules" = [
          {
            matches = [
              { "node.name" = "~.*analog.*"; }
            ];
            actions = {
              update-props = {
                "node.nick" = "int";
              };
            };
          }
          {
            matches = [
              { "node.name" = "~.*hdmi.*"; }
            ];
            actions = {
              update-props = {
                "node.nick" = "ext";
              };
            };
          }
        ];
        "monitor.bluez.rules" = [
          {
            matches = [
              { "node.name" = "~bluez_output.*"; }
            ];
            actions = {
              update-props = {
                "node.nick" = "bt";
              };
            };
          }
        ];
      };
    };
  };
}
