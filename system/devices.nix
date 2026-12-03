{ pkgs, ... }:

{
  services.udev.extraRules = builtins.concatStringsSep ", " [
    ''SUBSYSTEMS=="usb"''
    ''SUBSYSTEM=="block"''
    ''ACTION=="add"''
    ''ENV{ID_FS_USAGE}=="filesystem"''
    ''ENV{ID_FS_LABEL}=="?*"''
    ''RUN+="${builtins.concatStringsSep " " [
      ''${pkgs.systemd}/bin/systemd-mount''
      ''--no-block''
      ''--options=X-mount.mkdir''
      ''--owner=daniel''
      ''%N''
      ''/run/media/daniel/%E{ID_FS_LABEL}''
    ]}"''
  ];
}
