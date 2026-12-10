#!/bin/bash

start=$(date +%s%N)

# Read the file contents
content=$(<./data/1000_nums.txt)

# Remove brackets and commas (need to be a space-separated string for AWK)
clean_content=$(echo "$content" | sed 's/[][]//g' | tr -d ',')


vals_mode=$(printf "%s\n" $clean_content | awk '
{
    for (i = 1; i <= NF; i++) {
        freq[$i]++
        if (freq[$i] > bgst_freq) {
            bgst_freq = freq[$i]
        }
    }
}
END {
    for (num in freq) {
        if (freq[num] == bgst_freq) {
            modes[count++] = num
        }
    }
    printf "Mode: "
    for (i = 0; i < count; i++) {
        printf "%s%s", modes[i], (i < count - 1 ? ", " : "")
    }
    print ""
}')

printf "%s\n" "$vals_mode"

end=$(date +%s%N)
runtime=$(awk -v s="$start" -v e="$end" 'BEGIN { printf "%.4f", (e - s) / 1000000 }')

echo "Code executed in: $runtime ms"