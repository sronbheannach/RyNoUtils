import SwiftCompilerPlugin
import SwiftSyntax
import SwiftSyntaxBuilder
import SwiftSyntaxMacros

public struct ErrorMacro: MemberMacro {
	public static func expansion(of node: AttributeSyntax,
								 providingMembersOf declaration: some DeclGroupSyntax,
								 in context: some MacroExpansionContext) throws -> [DeclSyntax] {
		guard case .argumentList(let arguments) = node.arguments, arguments.count > 0 else {
			fatalError("compiler bug: you must specify each error type")
		}
		
		var args: [String] = []
		
		for argument in arguments {
			guard let segments = argument.expression.as(StringLiteralExprSyntax.self)?.segments,
				  segments.count == 1,
				  case .stringSegment(let literalSegment)? = segments.first else {
				fatalError("uhhhh, only raw strings allowed")
			}
			
			args.append(literalSegment.content.text)
		}
		
		var type: String? = nil
		var cursor = declaration.firstToken(viewMode: .sourceAccurate)
		
		while type == nil {
			guard let currentToken = cursor else { return [] }
			
			if currentToken.text == "class", let nextToken = currentToken.nextToken(viewMode: .sourceAccurate) {
				type = nextToken.text
				break
			}
			
			cursor = currentToken.nextToken(viewMode: .sourceAccurate)
		}
		
		guard let type = type else { return [] }
		
		let cases = args.map { "case \($0)" }.joined(separator: "\n")
		
		//TODO: have this get its access specifier from the class it is attached to
		let generatedEnum: DeclSyntax = """
public enum \(raw: type)Error: Error {
 \(raw: cases)
}
"""

		return [generatedEnum]
	}
}

@main
struct ErrorMacroPlugin: CompilerPlugin {
	let providingMacros: [Macro.Type] = [
		ErrorMacro.self,
	]
}
