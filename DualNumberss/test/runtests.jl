using DualNumbers
using Test

@testset "DualNumbers.jl" begin
    @testset "Constructors" begin
        d = Dual(1.0, 2.0)
        @test d.value == 1.0
        @test d.epsilon == 2.0
        @test Dual(1, 2) isa Dual{Int}
        @test Dual(1) isa Dual{Int}
        @test Dual(1).epsilon == 0
        @test Dual(1.0, 2) isa Dual{Float64}
    end

    @testset "Arithmetic" begin
        d1 = Dual(2.0, 1.0)
        d2 = Dual(3.0, 2.0)

        # Addition: (2+e) + (3+2e) = 5+3e
        @test d1 + d2 == Dual(5.0, 3.0)
        @test d1 + 1 == Dual(3.0, 1.0)
        @test 1 + d1 == Dual(3.0, 1.0)

        # Subtraction: (2+e) - (3+2e) = -1-e
        @test d1 - d2 == Dual(-1.0, -1.0)
        @test d1 - 1 == Dual(1.0, 1.0)

        # Multiplication: (2+e)*(3+2e) = 6 + (4+3)e = 6+7e
        @test d1 * d2 == Dual(6.0, 7.0)
        @test 2 * d1 == Dual(4.0, 2.0)

        # Division: (2+e)/(3+2e)
        # = (2+e)(3-2e)/9 = (6 -4e +3e)/9 = 6/9 - 1/9 e = 2/3 - 1/9 e
        @test d1 / d2 ≈ Dual(2/3, -1/9)
    end

    @testset "Power" begin
        d = Dual(2.0, 1.0)
        # d^3 = (2+e)^3 = 8 + 3*4*e = 8+12e
        @test d^3 == Dual(8.0, 12.0)
        
        # d^0.5
        @test d^0.5 ≈ sqrt(d)

        # 2^d = 2^(2+e) = 4 + 4 ln(2) e
        @test 2^d ≈ Dual(4.0, 4.0 * log(2))
        
        # d^d = (2+e)^(2+e)
        # = exp((2+e)ln(2+e))
        # ln(2+e) = ln2 + 1/2 e
        # (2+e)(ln2 + 0.5e) = 2ln2 + e + e ln2 = 2ln2 + e(1+ln2)
        # exp(...) = exp(2ln2) + exp(2ln2)*e(1+ln2) = 4 + 4(1+ln2)e
        @test d^d ≈ Dual(4.0, 4.0 * (1 + log(2)))
    end

    @testset "Elementary Functions" begin
        d = Dual(0.5, 1.0)
        x = 0.5
        
        @test sin(d) == Dual(sin(x), cos(x))
        @test cos(d) == Dual(cos(x), -sin(x))
        @test exp(d) == Dual(exp(x), exp(x))
        @test sqrt(d) == Dual(sqrt(x), 1/(2sqrt(x)))
    end

    @testset "Derivative Evaluation" begin
        # f(x) = x^2 + sin(x)
        f(x) = x^2 + sin(x)
        # f'(x) = 2x + cos(x)
        # f''(x) = 2 - sin(x)
        
        x0 = 2.0
        d = Dual(x0, 1.0)
        res = f(d)
        
        @test res.value == f(x0)
        @test res.epsilon == 2x0 + cos(x0)
        
        # Second derivative
        # Use nested duals
        x_dual_dual = Dual(Dual(x0, 1.0), Dual(1.0, 0.0))
        res_dual_dual = f(x_dual_dual)
        
        @test res_dual_dual.value.value == f(x0)
        @test res_dual_dual.value.epsilon == 2x0 + cos(x0) # f'(x0)
        @test res_dual_dual.epsilon.value == 2x0 + cos(x0) # f'(x0)
        @test res_dual_dual.epsilon.epsilon == 2 - sin(x0) # f''(x0)
    end
end
