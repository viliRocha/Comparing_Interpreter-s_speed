#!/bin/bash

# Exemplo: ./benchmark.sh "python3 put_in_order.py" 10
CMD=$1
RUNS=${2:-10}

echo "Benchmarking: $CMD ($RUNS runs)"

for ((i=1; i<=RUNS; i++)); do
    start=$(date +%s%N)
    eval "$CMD" > /dev/null
    end=$(date +%s%N)
    
    # Converte nanossegundos para milissegundos com 4 casas decimais
    ms=$(awk -v s="$start" -v e="$end" 'BEGIN { printf "%.4f", (e - s) / 1000000 }')
    echo "Run $i: $ms ms"
done
