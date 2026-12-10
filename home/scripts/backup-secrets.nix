{ writeShellApplication }:

writeShellApplication {
  name = "bus";
  text = ''
    # backup secrets to specified directory

    ymd=$(date +%F)
    dest="''${1:?usage: bus DEST}"
    prefix="''${dest%/}/''${ymd}"

    sudo cryptsetup luksHeaderBackup /dev/nvme0n1p2 \
      --header-backup-file "''${prefix}_luks-header.img"

    gpg -a --export-secret-keys > "''${prefix}_gpg-secret-keys.asc"
    gpg -a --export-ownertrust > "''${prefix}_gpg-ownertrust.txt"

    cp -r "''${HOME}/.ssh" "''${prefix}_ssh"

    cp -r "''${HOME}/.password-store" "''${prefix}_passwords"
  '';
}
