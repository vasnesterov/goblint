# plain multi-threaded search over a directory tree
"$BIN" --workers 8 pthread_mutex /usr/include >/dev/null
