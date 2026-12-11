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
      LoadCredentialEncrypted = "restic.cred:/persist/secrets/restic.cred";
      ExecStart = let script = pkgs.writeShellApplication {
        name = "backup";
        text = ''
          # backup home directory to usb0

          dest=/run/media/daniel/usb0/backup

          include() {
            cat << EOF
          .password-store
          arc
          lab
          src
          vm
          EOF
          }

          exclude() {
            cat << EOF
          lab/**/*.out
          vm/**/*.iso
          EOF

            for repo in "''${HOME}"/src/*/; do
              if [[ -d "''${repo}.git" ]]; then
                git -C "''${repo}" ls-files -oi --exclude-standard --directory \
                  | sed "s|.*|''${repo}&|"
              fi
            done
          }

          backup() {
            msg "BACKING UP"

            cd "$HOME"

            restic -r "''${dest}" backup \
              --password-file "''${CREDENTIALS_DIRECTORY}/restic.cred" \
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
