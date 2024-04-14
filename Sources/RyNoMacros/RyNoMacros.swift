import Foundation

@attached(member, names: named(Builder), arbitrary)
public macro builder() = #externalMacro(module: "BuilderMacroImpl", type: "BuilderMacroImpl")

@attached(member, names: arbitrary)
public macro withErrors(_ errors: String...) = #externalMacro(module: "ErrorMacroImpl", type: "ErrorMacro")

@freestanding(expression)
public macro placeholder<T>(_ value: T, forValueOf: String) -> (T) = #externalMacro(module: "PlaceholderImpl", type: "PlaceholderMacro")
