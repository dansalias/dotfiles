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
        background = theme.colors.hexAttrs.regular0;
        foreground = theme.colors.hexAttrs.regular7;
      } //
      theme.colors.hexAttrs;
    };
  };
}
