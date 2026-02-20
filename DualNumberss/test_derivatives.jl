include("src/DualNumbers.jl")

println("==================================================")
println(" Dual Number Derivative Evaluation Tests ")
println("==================================================")

f(x) = exp(sin(x)) + sqrt(x^2 + 1)
x1 = 2.0

println("\n[Test 1] Evaluating f(x) = exp(sin(x)) + sqrt(x^2 + 1) at x = $x1")

d1_1 = DualNumbers.Dual(x1, 1.0)
res1_1 = f(d1_1)
println("f($x1)   ≈ ", res1_1.value)
println("f'($x1)  ≈ ", res1_1.epsilon)

d1_2 = DualNumbers.Dual(DualNumbers.Dual(x1, 1.0), DualNumbers.Dual(1.0, 0.0))
res1_2 = f(d1_2)
println("f''($x1) ≈ ", res1_2.epsilon.epsilon)
println("-" ^ 50)

h(x) = x^3 - 3x^2 + 2x - 5
x2 = 3.0

println("\n[Test 2] Evaluating h(x) = x^3 - 3x^2 + 2x - 5 at x = $x2")

d2_1 = DualNumbers.Dual(x2, 1.0)
res2_1 = h(d2_1)
println("h($x2)   ≈ ", res2_1.value, "   (Expected: ", x2^3 - 3*x2^2 + 2*x2 - 5, ")")
println("h'($x2)  ≈ ", res2_1.epsilon, "   (Expected: ", 3*x2^2 - 6*x2 + 2, ")")

d2_2 = DualNumbers.Dual(DualNumbers.Dual(x2, 1.0), DualNumbers.Dual(1.0, 0.0))
res2_2 = h(d2_2)
println("h''($x2) ≈ ", res2_2.epsilon.epsilon, "   (Expected: ", 6*x2 - 6, ")")
println("-" ^ 50)

p(x) = cos(x) * log(x)
x3 = 1.5

println("\n[Test 3] Evaluating p(x) = cos(x) * log(x) at x = $x3")

d3_1 = DualNumbers.Dual(x3, 1.0)
res3_1 = p(d3_1)
println("p($x3)   ≈ ", res3_1.value)
println("p'($x3)  ≈ ", res3_1.epsilon)

d3_2 = DualNumbers.Dual(DualNumbers.Dual(x3, 1.0), DualNumbers.Dual(1.0, 0.0))
res3_2 = p(d3_2)
println("p''($x3) ≈ ", res3_2.epsilon.epsilon)
println("-" ^ 50)

q(x) = (x^2 + 1) / (x - 1)
x4 = 2.0

println("\n[Test 4] Evaluating q(x) = (x^2 + 1) / (x - 1) at x = $x4")

d4_1 = DualNumbers.Dual(x4, 1.0)
res4_1 = q(d4_1)
println("q($x4)   ≈ ", res4_1.value)
println("q'($x4)  ≈ ", res4_1.epsilon)

d4_2 = DualNumbers.Dual(DualNumbers.Dual(x4, 1.0), DualNumbers.Dual(1.0, 0.0))
res4_2 = q(d4_2)
println("q''($x4) ≈ ", res4_2.epsilon.epsilon)
println("==================================================")