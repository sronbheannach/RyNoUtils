import Foundation
import SwiftUI

@attached(member, names: named(Builder), arbitrary)
public macro Builder() = #externalMacro(module: "BuilderMacroImpl", type: "BuilderMacroImpl")

@freestanding(expression)
public macro Placeholder<T>(_ value: T, forValueOf: String) -> (T) = #externalMacro(module: "PlaceholderImpl", type: "PlaceholderMacro")

@freestanding(expression)
public macro HexColorLiteral(from: String) -> Color = #externalMacro(module: "HexColorLiteralImpl", type: "HexColorLiteralMacro")
