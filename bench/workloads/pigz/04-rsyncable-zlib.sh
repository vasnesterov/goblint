seq 1 1500000 >nums.txt
"$BIN" -p 4 -R -z -c nums.txt >out.zz && "$BIN" -d -c out.zz | cmp - nums.txt
