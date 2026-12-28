function zr() {
  if [[ -n "$ZELLIJ" ]]; then
      NEW_CURRENT_WORKING_DIR_ZELLIJ="$(basename "$(git rev-parse --show-toplevel 2>/dev/null || echo -)")"
      if [[ "$CURRENT_WORKING_DIR_ZELLIJ" != "$NEW_CURRENT_WORKING_DIR_ZELLIJ" ]]; then
          CURRENT_WORKING_DIR_ZELLIJ="$NEW_CURRENT_WORKING_DIR_ZELLIJ"
          zellij action rename-tab "$CURRENT_WORKING_DIR_ZELLIJ"
      fi
  fi
}

cd "$(find . -maxdepth 1 -mindepth 1 -type d -print -type d | cut -c 3- | fzf)" && zr && opencode
