{ pkgs, ... }:

{
  systemd.user.services.backup = {
    Unit = {
      Description = "backup to usb0";
      Requires = "run-media-daniel-usb0.mount";
      After = "run-media-daniel-usb0.mount";
    };

    Service = {
      Type = "oneshot";
      LoadCredentialEncrypted = "restic_password:/persist/secrets/restic.enc";
      ExecStart = let script = pkgs.writeShellApplication {
        name = "backup";
        text = ''
          # backup home directory to usb0

          dest=/run/media/daniel/usb0/backup

          include() {
            cat << EOF
          .gnupg
          .password-store
          .ssh
          arc
          bin
          lab
          vm
          EOF

            for repo in src/*/; do
              printf '%s\n' "''${repo}.git"
              comm -3 \
                <(git -C "''${repo}" ls-files -co --exclude-standard | sort) \
                <(git -C "''${repo}" ls-files --deleted | sort) \
                | sed "s|.*|''${repo}&|"
            done
          }

          exclude() {
            cat << EOF
          lab/**/*.out
          vm/**/*.iso
          EOF
          }

          backup() {
            msg "BACKING UP"

            cd "$HOME"

            restic -r "''${dest}" backup \
              --password-file "''${CREDENTIALS_DIRECTORY}/restic_password" \
              --files-from-verbatim <(include) \
              --exclude-file <(exclude)
          }

          if backup; then
            msg "BACKUP SUCCESSFUL" "success"
          else
            msg "BACKUP FAILED" "error"
          fi
        '';
      }; in "${script}/bin/backup";
    };

    Install = {
      WantedBy = [ "run-media-daniel-usb0.mount" ];
    };
  };
}
