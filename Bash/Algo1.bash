#!/bin/bash

# Mesure execution time
start=$(date +%s%N)

#Mesures execution time in seconds
#time put_in_order

# Read the file contents
content=$(<./data/1000_nums.txt)

# Remove brackets and commas (need to be a space-separated string for AWK)
clean_content=$(echo "$content" | sed 's/[][]//g' | tr -d ',')

# Function to sort numbers in increasing order using awk

# Using awk "sort" 
# sorted_numbers=$(echo $content | awk '{for(i=1;i<=NF;i++) print $i}' | sort -n)
sorted_numbers=$(printf "%s\n" $clean_content | awk '
{
    a[NR] = $0 + 0
}
END {
    for (i = 2; i <= NR; i++) {
        current = a[i]
        j = i - 1
        while (j >= 1 && a[j] > current) {
            a[j + 1] = a[j]
            j--
        }
        a[j + 1] = current
    }
    for (i = 1; i <= NR; i++) {
        print a[i]
    }
}')

echo "Ordered numbers: ${sorted_numbers[@]}"

end=$(date +%s%3N)

runtime=$(awk -v s="$start" -v e="$end" 'BEGIN { printf "%.4f", (e - s) / 1000000 }')

echo "Code executed in: $runtime milliseconds"
