#!/bin/bash


# Results are saved to results/output.txt

set -e

echo ""
echo "  Hybrid TSP Solver - Experiments"
echo ""

# Build if needed
if [ ! -f "./hybrid_tsp" ]; then
    echo "Building solver..."
    make
    echo ""
fi

# Experiment parameters
PARAMS="--pool-size 500 --sample-size 250 --local-steps 1 --patience 3 --threshold 0.75"

echo "Parameters: $PARAMS"
echo ""

# Output file
OUTPUT="results/output.txt"
echo "Results - $(date)" > "$OUTPUT"
echo "Parameters: $PARAMS" >> "$OUTPUT"
echo "==============================" >> "$OUTPUT"
echo "" >> "$OUTPUT"

# Small instances 
SMALL_INSTANCES="burma14 ulysses22 berlin52"

# Medium instances
MEDIUM_INSTANCES="pr264 pr439"

# Large instances 
LARGE_INSTANCES="pr1002 pr2392"

echo "Running small instances..."
for instance in $SMALL_INSTANCES; do
    echo "  $instance..."
    echo "Instance: $instance" >> "$OUTPUT"
    ./hybrid_tsp "data/${instance}.tsp" $PARAMS >> "$OUTPUT" 2>&1
    echo "" >> "$OUTPUT"
done

echo "Running medium instances..."
for instance in $MEDIUM_INSTANCES; do
    echo "  $instance..."
    echo "Instance: $instance" >> "$OUTPUT"
    ./hybrid_tsp "data/${instance}.tsp" $PARAMS >> "$OUTPUT" 2>&1
    echo "" >> "$OUTPUT"
done

echo ""
echo "Small and medium instances complete!"
echo "Results saved to: $OUTPUT"
echo ""


read -p "Run large instances (pr1002, pr2392)? [y/N] " -n 1 -r
echo ""

if [[ $REPLY =~ ^[Yy]$ ]]; then
    echo "Running large instances..."
    for instance in $LARGE_INSTANCES; do
        echo "  $instance..."
        echo "Instance: $instance" >> "$OUTPUT"
        ./hybrid_tsp "data/${instance}.tsp" $PARAMS >> "$OUTPUT" 2>&1
        echo "" >> "$OUTPUT"
    done
    echo "Large instances complete!"
fi

echo ""
echo "All done! Results in: $OUTPUT"
