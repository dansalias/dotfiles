{ lib, ... }:
{
  colors =
    let
      ltoa = list: builtins.listToAttrs (
          builtins.genList (i: {
            name = if i < 8 then "regular${toString i}" else "bright${toString (i - 8)}";
            value = builtins.elemAt list i;
          }) 16
        );
    in rec {
      hexList = [
        "151a24" # black
        "9c3939" # red
        "747d6f" # green
        "ad9254" # yellow
        "7f79b2" # blue
        "a176b7" # magenta
        "5d8b90" # cyan
        "c0c7d5" # white

        # bright
        "535d73" # black
        "c63737" # red
        "7abe53" # green
        "cfd22e" # yellow
        "938bdc" # blue
        "df87db" # magenta
        "62c1cb" # cyan
        "d2e1fe" # white
      ];

      rgbList = map
        (hex: map
          (i: lib.fromHexString (builtins.substring i 2 hex))
          [ 0 2 4 ]
        )
        hexList;

      hexAttrs = ltoa hexList;

      rgbAttrs = ltoa rgbList;
    };
}
