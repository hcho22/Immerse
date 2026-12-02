# shellcheck shell=bash
# Carries the setup wizard's progress from the product's earlier name, Immerse, to Immersia (the rename PRD, RN-31).
# Sourced by Scripts/setup-v2-services.sh. It acts only where the earlier progress file exists and today's does not.
# The renames in Convex and Clerk are confirmed before anything moves, so a run stopped there starts here again.

migrate_setup_state() {
  local old_file="${XDG_STATE_HOME:-$HOME/.local/state}/immerse/setup-v2-services.state" moved
  [[ -f "$old_file" && ! -e "$STATE_FILE" ]] || return 0
  say "An earlier run set the services up under the name Immerse. Two are renamed where they are, keeping their keys:"
  step "Convex: dashboard → the project immerse → Project Settings → rename it immersia (name and slug)."
  step "Clerk: the application Immerse → Settings → rename it Immersia."
  step "Clerk: Configure → Native applications → replace com.immerse.FilmJournal with $APP_BUNDLE_ID,"
  step "   and in the mobile SSO redirects replace com.immerse.FilmJournal://callback with $APP_BUNDLE_ID://callback."
  step "Clerk: where Sign in with Apple names the bundle ID, replace it there too, and in Google's OAuth client for iOS."
  say "The Apple identifiers, the R2 bucket and its token cannot be renamed; their stages run again."
  done_or_stop "Are Convex and Clerk renamed, where you had set them up?"
  mkdir -p "$STATE_DIR"
  chmod 700 "$STATE_DIR"
  moved=$(mktemp "$STATE_DIR/.state.XXXXXX")
  # The App Group is a new one, and the join host an earlier run was given may be a placeholder, so both are asked again.
  grep -vE '^(IMMERSE_(APP_GROUP|JOIN_HOST)|DONE_(apple-capabilities|app-clip|cloudflare-r2|r2-token|join-host|join-worker|convex-env|push|xcconfig|verify))=' \
    "$old_file" | sed 's/^IMMERSE_/IMMERSIA_/' > "$moved" || true
  chmod 600 "$moved"
  mv "$moved" "$STATE_FILE"
  mv "$old_file" "$old_file.moved"
  ok "moved the progress to $STATE_FILE (the earlier file is kept as $old_file.moved)"
}
