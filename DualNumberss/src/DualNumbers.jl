module DualNumbers

import Base: +, -, *, /, ^, convert, promote_rule, one, zero, inv, log, sin, cos, exp, sqrt, isapprox

export Dual

struct Dual{T <: Number} <: Number
    value::T
    epsilon::T
end

Dual(x::Number, y::Number) = Dual(promote(x, y)...)
Dual(x::Number) = Dual(x, zero(x))


function Base.show(io::IO, d::Dual)
    if d.epsilon >= 0
        print(io, "$(d.value) + $(d.epsilon)ε")
    else
        print(io, "$(d.value) - $(abs(d.epsilon))ε")
    end
end

promote_rule(::Type{Dual{T}}, ::Type{S}) where {T<:Number, S<:Number} = Dual{promote_type(T, S)}
promote_rule(::Type{Dual{T}}, ::Type{Dual{S}}) where {T<:Number, S<:Number} = Dual{promote_type(T, S)}

convert(::Type{Dual{T}}, x::S) where {T<:Number, S<:Number} = Dual(convert(T, x), zero(T))
convert(::Type{Dual{T}}, x::Dual{S}) where {T<:Number, S<:Number} = Dual(convert(T, x.value), convert(T, x.epsilon))
convert(::Type{Dual{T}}, x::Dual{T}) where {T<:Number} = x

+(d1::Dual, d2::Dual) = Dual(d1.value + d2.value, d1.epsilon + d2.epsilon)
-(d1::Dual, d2::Dual) = Dual(d1.value - d2.value, d1.epsilon - d2.epsilon)
*(d1::Dual, d2::Dual) = Dual(d1.value * d2.value, d1.value * d2.epsilon + d1.epsilon * d2.value)
/(d1::Dual, d2::Dual) = Dual(d1.value / d2.value, (d1.epsilon * d2.value - d1.value * d2.epsilon) / (d2.value * d2.value))

-(d::Dual) = Dual(-d.value, -d.epsilon)
inv(d::Dual) = Dual(inv(d.value), -d.epsilon / (d.value * d.value))


sin(d::Dual) = Dual(sin(d.value), cos(d.value) * d.epsilon)
cos(d::Dual) = Dual(cos(d.value), -sin(d.value) * d.epsilon)
exp(d::Dual) = Dual(exp(d.value), exp(d.value) * d.epsilon)
log(d::Dual) = Dual(log(d.value), d.epsilon / d.value)
sqrt(d::Dual) = Dual(sqrt(d.value), d.epsilon / (2 * sqrt(d.value)))

^(d::Dual, n::Integer) = Dual(d.value^n, n * d.value^(n-1) * d.epsilon)
^(d::Dual, r::Real) = Dual(d.value^r, r * d.value^(r-1) * d.epsilon)
^(a::Real, d::Dual) = Dual(a^d.value, a^d.value * log(a) * d.epsilon)
^(d1::Dual, d2::Dual) = Dual(d1.value^d2.value, d1.value^d2.value * (d2.epsilon * log(d1.value) + d2.value * d1.epsilon / d1.value))


zero(::Type{Dual{T}}) where {T} = Dual(zero(T), zero(T))
one(::Type{Dual{T}}) where {T} = Dual(one(T), zero(T))
zero(d::Dual) = zero(typeof(d))
one(d::Dual) = one(typeof(d))


isapprox(d1::Dual, d2::Dual; kwargs...) = isapprox(d1.value, d2.value; kwargs...) && isapprox(d1.epsilon, d2.epsilon; kwargs...)
isapprox(d1::Dual, n::Number; kwargs...) = isapprox(d1, Dual(n); kwargs...)
isapprox(n::Number, d1::Dual; kwargs...) = isapprox(Dual(n), d1; kwargs...)

end
