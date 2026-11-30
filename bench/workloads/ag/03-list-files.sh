# list matching files, stop each file after the first match
"$BIN" --workers 8 -l -m 1 define /usr/include >/dev/null
