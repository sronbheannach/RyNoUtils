import Foundation

@attached(member, names: named(Builder), arbitrary)
public macro builder() = #externalMacro(module: "BuilderMacroImpl", type: "BuilderMacroImpl")
