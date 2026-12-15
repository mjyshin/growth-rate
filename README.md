# growth-rate

[Data](https://github.com/mjyshin/growth-rate/tree/main/data) and [code](https://github.com/mjyshin/growth-rate/tree/main/src) used in the paper ['Leveraging regularity in COVID-19 growth rate dynamics for epidemic wave forecasting'](https://doi.org/10.1016/j.epidem.2026.100908) by Shin, Paireau and Cauchemez (2026).

This repository uses two [Julia](https://julialang.org) packages: [TimeSeriesDecompositions.jl](https://github.com/mjyshin/TimeSeriesDecompositions.jl) for smoothing and [EpidemicRates.jl](https://github.com/mjyshin/EpidemicRates.jl) for forecasting. Julia can be installed using [juliaup](https://github.com/julialang/juliaup).

## Running the notebooks

We assume a working [Jupyter](https://jupyter.org) installation. If you do not already have a Julia kernel with the necessary packages, copy and paste the following code on the command line in your desired directory, which will create a Jupyter kernel called "Julia (growth-rate)" with this repository's Julia environment:

```sh
git clone https://github.com/mjyshin/growth-rate.git
cd growth-rate
julia --project=. -e 'ENV["IJULIA_NODEFAULTKERNEL"] = "1"; using Pkg; Pkg.instantiate(); using IJulia; installkernel("Julia (growth-rate)", "--project=$(pwd())")'
```
