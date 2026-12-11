{ pkgs, theme, ... }:

let browserTheme = pkgs.writeTextDir "manifest.json" (builtins.toJSON {
    manifest_version = 3;
    version = "0.0.0";
    name = "custom";
    theme = with theme.colors.rgbAttrs; {
      colors = {
        frame = [ 6 8 11 ];
        toolbar = regular0;
        toolbar_button_icon = bright0;
        toolbar_text = regular7;
        tab_text = regular7;
        tab_background_text = bright0;
        omnibox_background = regular0;
        omnibox_text = regular7;
      };
      tints = {
        frame_inactive = [ (-1.0) 0.3 0.55 ];
      };
    };
  });
in {
  environment.systemPackages = [
    (pkgs.chromium.override {
      commandLineArgs = [
        "--load-extension=${browserTheme}"
      ];
    })
  ];

  programs.chromium = {
    enable = true;
    initialPrefs = {
      browser = {
        custom_chrome_frame = false;
      };
    };
    extraOpts = {
      "HighEfficiencyModeEnabled" = true;
      "RestoreOnStartup" = 5;
      ExtensionSettings = {
        "naepdomgkenhinolocfifgehidddafch" = {
          toolbar_pin = "force_pinned";
        };
      };
    };
  };

  programs.browserpass.enable = true;
}
