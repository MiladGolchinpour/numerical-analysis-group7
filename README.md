# Numerical Analysis Final Project — Group 7

A numerical investigation of two classical mean value theorems, implemented in MATLAB / GNU Octave.

## Overview

This project numerically verifies two fundamental theorems from calculus on the function:

$$F(x) = 1 + \int_{0}^{\ln x} \sin(e^t) \, dt$$

over the interval [2.5, 3].

### Integral Mean Value Theorem

Find *c*₁ ∈ [a, b] such that:

$$F(c_1) = \frac{1}{b-a} \int_{a}^{b} F(x) \, dx$$

### Mean Value Theorem for Derivatives

Find *c*₂ ∈ [a, b] such that:

$$F'(c_2) = \frac{F(b) - F(a)}{b - a}$$

## Numerical Methods

| Task | Method |
|---|---|
| Integral evaluation | Simpson's 1/3 Rule |
| Root finding for *c*₁ | Bisection Method |
| Numerical differentiation | Newton Divided Difference interpolation |
| Root finding for *c*₂ | Secant Method |

## Output

Running `main.m` prints the following to the console:

```matlab
=======results=======

integral mean value theorem
average value : 1.8755334690
c1            : 2.7221142054
F(c1)         : 1.8755334703
error         : 1.32e-09

derivative mean value theorem
average slope : 0.1402647126
c2            : 2.7461770787
F'(c2)        : 0.1402647126
error         : 9.26e-12
```

### Figures

<p align="center">
  <img src="figures/integral_mean_value.png" width="45%">
  &nbsp;&nbsp;&nbsp;&nbsp;
  <img src="figures/derivative_mean_value.png" width="45%">
</p>

## How to Run

1. Clone the repository:

   ```bash
   git clone https://github.com/MiladGolchinpour/numerical-analysis-group7.git
   ```

2. Open the project in MATLAB or [Octave](https://octave-online.net).

3. Run the `main.m` script

To regenerate the plots, uncomment the `plot_results` call at the bottom of `main.m`.

## Project Structure

```text
.
├── src/
│   ├── main.m                  # Entry point — run this
│   ├── F.m                     # Defines the function F(x)
│   ├── compute_average.m       # Computes the average value via Simpson's rule
│   ├── find_c_integral.m       # Finds c₁ using Bisection
│   ├── compute_derivative.m    # Approximates F'(x) via Newton interpolation
│   ├── find_c_derivative.m     # Finds c₂ using Secant method
│   └── plot_results.m          # Generates visualization plots
├── figures/
│   ├── integral_mean_value.png
│   └── derivative_mean_value.png
├── report/
│   ├── report.pdf
│   └── report.docx             # May be broken - Made it with Apple Pages not MS Word
├── TA/                         # Pre-provided numerical routines
│   ├── func_func_simpson_1_3.m
│   ├── func_func_bisection.m
│   ├── func_func_secant.m
│   └── func_func_newton_divided_difference.m
└── README.md
```

## Acknowledgment

Developed as part of a university Numerical Analysis course.

The `TA/` implementations were adapted from [this repository](https://github.com/aforouz/numerical_programming/tree/main/Matlab/calculus). A minor issue in the provided Bisection method (`Nf` → `NvalF`) was corrected before use.
