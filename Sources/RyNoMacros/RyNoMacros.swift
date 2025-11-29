import Foundation

@attached(member, names: named(Builder), arbitrary)
public macro Builder() = #externalMacro(module: "BuilderMacroImpl", type: "BuilderMacroImpl")

@freestanding(expression)
public macro Placeholder<T>(_ value: T, forValueOf: String) -> (T) = #externalMacro(module: "PlaceholderImpl", type: "PlaceholderMacro")

#if canImport(SwiftUI)
import SwiftUI

@freestanding(expression)
public macro HexColorLiteral(from: String) -> Color = #externalMacro(module: "HexColorLiteralImpl", type: "HexColorLiteralMacro")
#endif
