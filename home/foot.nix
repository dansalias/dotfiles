{ theme, ... }:

{
  programs.foot = {
    enable = true;
    settings = {
      main = {
        font = "Hack:size=11";
        line-height = "17";
        pad = "4x4";
      };
      colors-dark = {
        background = builtins.elemAt theme.colors 0;
        foreground = builtins.elemAt theme.colors 7;
      } //
      theme.colorAttrs;
    };
  };
}
