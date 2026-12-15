#!/bin/sh
# Lists the paths in a project that no line in MAP.md covers.
# Prints nothing where there is no MAP.md or where every path is covered.
#
# What is checked: each folder at the top of the project, and each document,
# image or spreadsheet anywhere in it. Scripts, configuration and other
# machinery are not checked, and neither are Lelebet's own pieces, anything
# git ignores, or anything whose name starts with a dot.
#
# A path is covered where a map line names it, names a folder above it,
# names a set it belongs to (a line with a star, such as photos/*.jpg), or
# names the file by its name alone. A top folder is also covered where a map
# line names anything inside it.

if [ "${1:-}" = "--session-start" ]; then
  [ -f QUEUE.md ] || exit 0
  : "${PLUGIN_ROOT:?}" "${HOME:?}"
  printf 'Lelebet: this project is adopted. Read the Lelebet rules at %s before answering and follow them for the session.\n' "$PLUGIN_ROOT/skill-nonspecific-rules.md"
  printf 'Lelebet: the project list is at %s\n' "$HOME/.lelebet/projects.md"
fi

[ -f MAP.md ] || exit 0

{
  if git rev-parse --is-inside-work-tree >/dev/null 2>&1; then
    git -c core.quotepath=off ls-files --deleted | sed 's/^/DELETED:/'
    git -c core.quotepath=off ls-files --cached --others --exclude-standard
  else
    find . \( -name '.*' ! -name . -o -name node_modules -o -name venv -o -name __pycache__ \) -prune -o -type f -print | sed 's|^\./||'
  fi
} | awk -v limit=1200 '
function clean(s) {
  sub(/\r$/, "", s)
  gsub(/\\/, "/", s)
  sub(/^\.\//, "", s)
  sub(/\/+$/, "", s)
  return tolower(s)
}
function base(s,   i) {
  i = s
  sub(/^.*\//, "", i)
  return i
}
function covered(p, isfolder,   k, e) {
  for (k = 1; k <= n; k++) {
    e = entry[k]
    if (isfolder && index(e, p "/") == 1) return 1
    if (isglob[k]) {
      if (!isfolder && p ~ pattern[k]) return 1
      continue
    }
    if (p == e) return 1
    if (index(p, e "/") == 1) return 1
    if (!isfolder && index(e, "/") == 0 && base(p) == e) return 1
  }
  return 0
}
FILENAME == "MAP.md" {
  line = $0
  if (line ~ /^[ \t]*[-*][ \t]+`/) {
    sub(/^[^`]*`/, "", line)
    sub(/`.*$/, "", line)
    line = clean(line)
    if (line != "") {
      n++
      entry[n] = line
      isglob[n] = (index(line, "*") > 0)
      if (isglob[n]) {
        r = line
        gsub(/[.+?^$(){}|\[\]]/, "\\\\&", r)
        gsub(/\*/, ".*", r)
        pattern[n] = "^" r "$"
      }
    }
  }
  next
}
{
  sub(/\r$/, "")
  if (index($0, "DELETED:") == 1) { gone[substr($0, 9)] = 1; next }
  if ($0 == "" || ($0 in gone) || ($0 in seen)) next
  seen[$0] = 1
  files[++total] = $0
}
END {
  own["queue.md"]; own["spec.md"]; own["map.md"]; own["claude.md"]; own["agents.md"]
  own["research"]; own["queue-attachments"]; own["temp"]
  for (f = 1; f <= total; f++) {
    shown = files[f]
    p = clean(shown)
    cut = index(p, "/")
    top = (cut > 0) ? substr(p, 1, cut - 1) : p
    if (substr(top, 1, 1) == "." || (top in own)) continue
    if (p ~ /\/\./) continue
    if (p ~ /(^|\/)(node_modules|venv|__pycache__)\//) continue
    if (cut > 0) {
      if (!(top in checked)) {
        checked[top] = covered(top, 1) ? "yes" : "no"
        if (checked[top] == "no") found[++count] = substr(shown, 1, cut)
      }
      if (checked[top] == "no") continue
    }
    if (p !~ /\.(md|txt|rtf|pdf|docx?|pptx?|xlsx?|csv|odt|ods|odp|png|jpe?g|gif|webp|svg|ics)$/) continue
    if (!covered(p, 0)) found[++count] = shown
  }
  if (count == 0) exit
  out = ""
  for (f = 1; f <= count; f++) {
    if (length(out) + length(found[f]) > limit) {
      out = out ", and " (count - f + 1) " more"
      break
    }
    out = out (f > 1 ? ", " : "") found[f]
  }
  printf "\nLelebet: %d path%s that no line in MAP.md covers: %s\n", count, (count == 1 ? "" : "s"), out
}
' MAP.md -
