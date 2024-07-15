import Foundation

@attached(member, names: named(Builder), arbitrary)
public macro Builder() = #externalMacro(module: "BuilderMacroImpl", type: "BuilderMacroImpl")

@freestanding(expression)
public macro Placeholder<T>(_ value: T, forValueOf: String) -> (T) = #externalMacro(module: "PlaceholderImpl", type: "PlaceholderMacro")

@attached(member, names: named(View))
public macro WithCreationView() = #externalMacro(module: "CreationViewMacroImpl", type: "CreationViewMacro")

@attached(peer)
public macro CreationViewField() = #externalMacro(module: "CreationViewMacroImpl", type: "CreationViewFieldMacro")
