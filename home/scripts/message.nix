{ writeShellApplication }:

writeShellApplication {
  name = "msg";
  text = ''
    # get or set a message for waybar (custom/notify)
    #
    # usage:
    #     msg
    #     msg MESSAGE_STRING <error|success>

    MESSAGE_FILE="$XDG_RUNTIME_DIR/message"

    _signal() {
      pkill --signal SIGRTMIN+2 waybar
    }

    _clear() {
      sleep 3
      : > "$MESSAGE_FILE"
      _signal
    }

    get_message() {
      if [[ -f "$MESSAGE_FILE" ]]; then
        cat "$MESSAGE_FILE"
      fi
    }

    set_message() {
      printf '%s\n\n%s' "$@" > "$MESSAGE_FILE"
      _signal

      if [[ "''${2:-}" == "success" ]]; then
        _clear &
      fi
    }

    if [[ $# == 0 ]]; then
      get_message
    else
      set_message "$@"
    fi
  '';
}
