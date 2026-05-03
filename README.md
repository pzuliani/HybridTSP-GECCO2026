# HybridTSP-GECCO2026

## Requirements

- C++17 compatible compiler
- Make

## Usage

```bash
./hybrid_tsp <tsp_file> [options]
```

### Options

| Option | Default | Description |
|--------|---------|-------------|
| `--pool-size N` | 50 | Size of solution pool (N_I) |
| `--sample-size N` | 30 | Sample size (N_S) |
| `--threshold T` | 0.95 | Edge fixing threshold |
| `--patience K` | 10 | Convergence patience |
| `--local-steps N` | 100 | Local search steps for initial pool |
| `--qa-g0 G` | 300.0 | Initial transverse field |
| `--qa-t T` | 3.33 | Temperature (PT = 100) |
| `--qa-p P` | 30 | Number of Trotter slices |
| `--qa-steps N` | 1000 | PIMC Monte Carlo steps |

### Example

```bash
./hybrid_tsp data/berlin52.tsp --pool-size 500 --sample-size 250 --local-steps 1 --patience 3 --threshold 0.75
```

## Data Files

TSP instances in `data/` are from [TSPLIB](http://comopt.ifi.uni-heidelberg.de/software/TSPLIB95/).
