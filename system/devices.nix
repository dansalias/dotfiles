{ pkgs, ... }:

{
  services.udev.extraRules = builtins.concatStringsSep ", " [
    ''SUBSYSTEMS=="usb"''
    ''SUBSYSTEM=="block"''
    ''ACTION=="add"''
    ''ENV{ID_FS_UUID}=="FABA-2593"''
    ''RUN+="${builtins.concatStringsSep " " [
      ''${pkgs.systemd}/bin/systemd-mount''
      ''--no-block''
      ''--options=X-mount.mkdir''
      ''--owner=daniel''
      ''%N''
      ''/run/media/daniel/usb0''
    ]}"''
  ];
}
