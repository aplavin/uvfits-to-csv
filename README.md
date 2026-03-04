# uvfits to CSV

Extract Stokes I (pseudo-I from parallel hands) visibility amplitudes from a UVFITS file into a flat CSV.

## Install

Requires Julia >= 1.10, see https://julialang.org/downloads/.

Then instantiate the environment:
```sh
julia --project -e 'using Pkg; Pkg.instantiate()'
```

## Usage

```sh
julia --project run.jl path/to/data.uvfits
```

Outputs `path/to/data.csv` with columns: `datetime, ant1, ant2, u_wl, v_wl, u_m, v_m, freq_ghz, amplitude, error`.
