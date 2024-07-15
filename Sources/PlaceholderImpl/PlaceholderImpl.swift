import SwiftCompilerPlugin
import SwiftSyntax
import SwiftSyntaxBuilder
import SwiftSyntaxMacros
import SwiftDiagnostics

public struct PlaceholderMacro: ExpressionMacro {
	public static func expansion(
		of node: some FreestandingMacroExpansionSyntax,
		in context: some MacroExpansionContext
	) -> ExprSyntax {
		guard node.argumentList.count == 2 else {
			fatalError("compiler bug: the macro does not have the correct number of arguments")
		}
		
		let startIndex = node.argumentList.startIndex
		let placeholderValue = node.argumentList[startIndex].expression
		let placeholderKey = node.argumentList[node.argumentList.index(after: startIndex)].expression
		
		context.diagnose(Diagnostic(node: node.poundToken,
									message: PlaceholderMacroDiagnostic.placeholderMsg(key: "\(placeholderKey)")))

		return "\(placeholderValue)"
	}
}

@main
struct PlaceholderPlugin: CompilerPlugin {
	let providingMacros: [Macro.Type] = [
		PlaceholderMacro.self,
	]
}

enum PlaceholderMacroDiagnostic: DiagnosticMessage {
	case placeholderMsg(key: String)

	var severity: DiagnosticSeverity {
#if DEBUG
		return .warning
#else
		return .error
#endif
	}

	var message: String {
		switch self {
			case .placeholderMsg(let key):
				return "Replace placeholder with value for \(key)"
		}
	}

	var diagnosticID: MessageID {
		switch self {
			case .placeholderMsg:
				MessageID(domain: "RyNoMacros", id: "placeholder")
		}
	}
}

struct PlaceholderDiagnosticMessage: DiagnosticMessage {
	var message: String
	var diagnosticID: SwiftDiagnostics.MessageID
	var severity: SwiftDiagnostics.DiagnosticSeverity
}
