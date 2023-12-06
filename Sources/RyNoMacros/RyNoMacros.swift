import Foundation

@attached(member, names: named(Builder), arbitrary)
public macro builder() = #externalMacro(module: "BuilderMacroImpl", type: "BuilderMacroImpl")

@freestanding(expression)
public macro placeholder<T>(_ value: T, forValueOf: String) -> (T) = #externalMacro(module: "PlaceholderImpl", type: "PlaceholderMacro")
