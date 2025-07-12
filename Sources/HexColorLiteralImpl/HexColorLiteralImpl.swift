import SwiftCompilerPlugin
import SwiftSyntax
import SwiftSyntaxBuilder
import SwiftSyntaxMacros
import SwiftDiagnostics

public struct HexColorLiteralMacro: ExpressionMacro {
	public static func expansion(
		of node: some FreestandingMacroExpansionSyntax,
		in context: some MacroExpansionContext
	) -> ExprSyntax {
		
		guard let argumentValue = node.argumentList[node.argumentList.startIndex].expression.as(StringLiteralExprSyntax.self),
			  let hexCode = argumentValue.representedLiteralValue,
			  hexCode.wholeMatch(of: /#?[a-fA-F0-9]{6}/) != nil else {
			context.diagnose(Diagnostic(node: node.poundToken, message: HexColorLiteralMacroDiagnostic.invalidHexColorCode))
			return "nil"
		}
		
		//Chop off # symbol, if it exists
		let parsedHex = hexCode.suffix(6)
		
		let r = String(parsedHex.prefix(2))
		let g = String(parsedHex.prefix(4).suffix(2)) //FIXME: aaaa
		let b = String(parsedHex.suffix(2))
		
		let rf = r == "00" ? "0" : "0x\(r)"
		let gf = g == "00" ? "0" : "0x\(g)"
		let bf = b == "00" ? "0" : "0x\(b)"

		return "Color(red: \(raw: rf) / 0xFF, green: \(raw: gf) / 0xFF, blue: \(raw: bf) / 0xFF)"
	}
}

@main
struct HexColorMacroPlugin: CompilerPlugin {
	let providingMacros: [Macro.Type] = [
		HexColorLiteralMacro.self,
	]
}

enum HexColorLiteralMacroDiagnostic: DiagnosticMessage {
	case invalidHexColorCode

	var severity: DiagnosticSeverity {
		return .error
	}

	var message: String {
		switch self {
			case .invalidHexColorCode:
				return "Hex color code is invalid"
		}
	}

	var diagnosticID: MessageID {
		switch self {
			case .invalidHexColorCode:
				MessageID(domain: "RyNoMacros", id: "hexColorMacro-error")
		}
	}
}
