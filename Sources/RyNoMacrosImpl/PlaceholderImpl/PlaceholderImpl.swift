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
		
#if DEBUG
		context.diagnose(Diagnostic(node: node.poundToken,
									message: PlaceholderDiagnosticMessage(message: "Replace placeholder with value for \(placeholderKey)", diagnosticID: MessageID(domain: "placeholderMacro", id: "placeholderReplacement"), severity: .warning)))
#else
		context.diagnose(Diagnostic(node: node.poundToken,
									message: PlaceholderDiagnosticMessage(message: "Replace placeholder with value for \(placeholderKey)", diagnosticID: MessageID(domain: "placeholderMacro", id: "placeholderReplacement"), severity: .error)))
#endif

		return "\(placeholderValue)"
	}
}

@main
struct PlaceholderPlugin: CompilerPlugin {
	let providingMacros: [Macro.Type] = [
		PlaceholderMacro.self,
	]
}

struct PlaceholderDiagnosticMessage: DiagnosticMessage {
	var message: String
	var diagnosticID: SwiftDiagnostics.MessageID
	var severity: SwiftDiagnostics.DiagnosticSeverity
}
