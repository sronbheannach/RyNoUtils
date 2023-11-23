import Foundation

@attached(member, names: named(Builder), arbitrary)
public macro builderModel() = #externalMacro(module: "BuilderMacroImpl", type: "BuilderMacroImpl")
