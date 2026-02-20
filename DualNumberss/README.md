
‼️ Acknowledgments & References

Please note that this project was not entirely coded from scratch by myself. I'm still a rookie Prof. Sezer but I believe, not in a near future though, I'll be able to code like you and create my own models. 

I utilized several external tools and references to complete this assignment:

Code Assistance: Gemini and Jules were used to assist with code generation, debugging, and problem-solving.

Mathematical Reference: The implementation and mathematical logic heavily reference the "wias berlin de dual numbers" materials.

README Format: The aesthetic and structure of this README.md file were inspired by a Terraform docs Reddit file.

➗ DualNumbers.jl

A standalone Julia package for Dual Number Arithmetic and Forward-Mode Automatic Differentiation.

This package was developed to seamlessly compute exact first- and second-order derivatives without the need for symbolic differentiation or finite difference approximations.

📖 Overview

A dual number is an extension of the real numbers, defined as $D = a + b\varepsilon$ where $\varepsilon^2 = 0$. This mathematical property allows dual numbers to evaluate a function and its derivative simultaneously based on the Taylor series expansion:

$f(a + b\varepsilon) = f(a) + b \cdot f'(a)\varepsilon$

✨ Features Supported

Operator Overloading: Core arithmetic (+, -, *, /, ^)

Elementary Math Functions: sin, cos, exp, log, sqrt, etc.

Nested Dual Numbers: Support for nested types (e.g., Dual{Dual{Float64}}) to compute exact second-order derivatives dynamically.

🚀 Installation

This package is designed to be run locally.

Option 1: Include from source
Place the DualNumbers folder in your working directory and include the source file directly in your script:

include("src/DualNumbers.jl")


Option 2: Install via Julia Pkg Mode
Open the Julia REPL, enter the package manager by pressing ], and add the local path:

pkg> add path/to/DUALNUMBERSS


💻 Example Usage

1. First-Order Derivatives

To evaluate a function and its first derivative, pass a Dual number into your function with the target $x$ value and an initial $\varepsilon$ (epsilon) seed of 1.0.

include("src/DualNumbers.jl")

# Define a mathematical function
f(x) = exp(sin(x)) + sqrt(x^2 + 1)

# Evaluate at x = 2.0 by creating a Dual Number: 2.0 + 1.0ε
d = DualNumbers.Dual(2.0, 1.0)
result = f(d)

println("Value f(2.0): ", result.value)
println("First Derivative f'(2.0): ", result.epsilon)


2. Second-Order Derivatives

Because Dual is parameterized as Dual{T<:Number}, you can nest Dual numbers to calculate higher-order derivatives like $f''(x)$. Wrap a Dual number inside another Dual number to track multiple differentiation passes.

include("src/DualNumbers.jl")

f(x) = x^3 - 3x^2 + 2x - 5
x_val = 3.0

# Initialize a nested Dual number
nested_d = DualNumbers.Dual(DualNumbers.Dual(x_val, 1.0), DualNumbers.Dual(1.0, 0.0))
result = f(nested_d)

# Extracting the values dynamically:
println("Value f(3.0):               ", result.value.value)
println("First Derivative f'(3.0):   ", result.value.epsilon) 
println("Second Derivative f''(3.0): ", result.epsilon.epsilon) 


📊 Test Suite & Results

A comprehensive test file (test_derivatives.jl) is included in the repository. Running this file validates the package against complex polynomials, trigonometry, and quotient rules.

Run the tests:

julia> include("test_derivatives.jl")


Expected Console Output:

==================================================
 Dual Number Derivative Evaluation Tests 
==================================================

[Test 1] Evaluating f(x) = exp(sin(x)) + sqrt(x^2 + 1) at x = 2.0
f(2.0)   ≈ 4.718645558913165
f'(2.0)  ≈ -0.1386807968536034
f''(2.0) ≈ -2.835477819854746
--------------------------------------------------

[Test 2] Evaluating h(x) = x^3 - 3x^2 + 2x - 5 at x = 3.0
h(3.0)   ≈ 1.0   (Expected: 1.0)
h'(3.0)  ≈ 11.0  (Expected: 11.0)
h''(3.0) ≈ 12.0  (Expected: 12.0)
==================================================
