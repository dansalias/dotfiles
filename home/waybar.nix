{ theme, ... }:

let
  disks = [ "usb0" "wdhdd" ];
  diskModules = builtins.listToAttrs (map (disk:
    let
      path = "/run/media/daniel/${disk}";
    in {
      name = "custom/disk#${disk}";
      value = {
        exec = "mountpoint -q ${path} && df -h --output=pcent ${path} | tail -n 1";
        format = "<span color='#777'>${disk}:</span>{}";
        interval = 5;
      };
  }) disks);
in {
  programs.waybar = {
    enable = true;
    systemd.enable = true;

    settings = {
      mainBar = {
        layer = "top";
        modules-left = [
          "disk"
          "memory"
          "cpu"
        ] ++ builtins.attrNames diskModules ++ [
          "custom/message"
        ];
        modules-center = [
          "clock"
        ];
        modules-right = [
          "network"
          "bluetooth"
          "wireplumber"
          "custom/backlight"
          "battery"
        ];
        disk = {
          "interval" = 5;
          "format" = "<span color='#777'>hdd:</span> {percentage_used}%";
        };
        memory = {
          "interval" = 1;
          "format" = "<span color='#777'>mem:</span> {percentage}%";
        };
        cpu = {
          "interval" = 1;
          "format" = "<span color='#777'>cpu:</span> {usage}%";
        };
        clock = {
          "interval" = 1;
          "format" = "{:%a %b %d - %H:%M}";
          "format-alt" = "{:%Y-%m-%d %H:%M:%S (%Z/UTC%z)}";
          "tooltip" = false;
        };
        network = {
          "format" = "<span color='#777'>net:</span> {essid}";
        };
        bluetooth = {
          "format" = "<span color='#777'>bt:</span> {num_connections}";
        };
        wireplumber = {
          "format" = "<span color='#777'>vol({node_name}):</span> {volume}%";
          "format-muted" = "<span color='#777'>vol({node_name}):</span> &lt;muted&gt;";
          "tooltip" = false;
        };
        "custom/backlight" = {
          "exec" = "${../scripts/backlight.sh} get";
          "format" = "<span color='#777'>bl:</span> {text}";
          "signal" = 1;
        };
        "custom/message" = {
          "exec" = "msg";
          "format" = "<span color='#777'>msg:</span> {text}";
          "hide-empty-text" = true;
          "signal" = 2;
        };
        battery = {
          "format" = "<span color='#777'>bat:</span> {capacity}%";
        };
      } // diskModules;
    };

    style = ''
      * {
        font: 0.75rem 'Hack', monospace;
      }

      window#waybar {
        background: none;
        color: #abaca6;
      }

      label.module {
        padding: 0.3rem 0.5rem 0.16rem;
      }

      #custom-message.error {
        color: #${theme.colors.hexAttrs.bright1};
      }

      #custom-message.success {
        color: #${theme.colors.hexAttrs.bright2};
      }
    '';
  };
}
