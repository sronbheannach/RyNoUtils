import SwiftCompilerPlugin
import SwiftSyntax
import SwiftSyntaxBuilder
import SwiftSyntaxMacros

public struct BuilderMacroImpl: MemberMacro {
	public static func expansion(of node: AttributeSyntax,
								 providingMembersOf declaration: some DeclGroupSyntax,
								 in context: some MacroExpansionContext) throws -> [DeclSyntax] {
		var initArgList: [String] = []
		var initAssignmentList: [String] = []
		var builderMemberList: [String] = []
		var builderArgList: [String] = []
		var builderGuardChecks: [String] = []
		
		var type: String? = nil
		var cursor = declaration.firstToken(viewMode: .sourceAccurate)
		
		while type == nil {
			guard let currentToken = cursor else { return [] }
			
			if currentToken.text == "class" || currentToken.text == "struct", let nextToken = currentToken.nextToken(viewMode: .sourceAccurate) {
				type = nextToken.text
				break
			}
			
			cursor = currentToken.nextToken(viewMode: .sourceAccurate)
		}
		
		guard let type = type else { return [] }
		
		for member in declaration.memberBlock.members {
			let bindings = member.decl.as(VariableDeclSyntax.self)?.bindings
			let propertyName = bindings?.first?.pattern.as(IdentifierPatternSyntax.self)?.identifier.text
			var propertyType = bindings?.first?.typeAnnotation?.as(TypeAnnotationSyntax.self)?.type.description
			
			var isOptional: Bool = false
			
			if propertyType != nil {
				isOptional = propertyType!.last == "?"
				
				if isOptional {
					propertyType = String(propertyType!.prefix(propertyType!.count - 1))
				}
			}
			
			guard let propertyName = propertyName, let propertyType = propertyType else { continue }
			
			initArgList.append("\(propertyName): \(propertyType)\(isOptional ? "?" : "")")
			initAssignmentList.append("self.\(propertyName) = \(propertyName)")
			
			builderMemberList.append("var \(propertyName): \(propertyType)?")
			builderArgList.append("\(propertyName): \(propertyName)")
			
			if !isOptional {
				builderGuardChecks.append("let \(propertyName) = \(propertyName)")
			}
		}
		
		var builderContent = ""
		
		if !builderGuardChecks.isEmpty {
			builderContent = "guard \(builderGuardChecks.joined(separator: ", ")) else { return nil }\n\n"
		}
		
		builderContent = "\(builderContent)return \(type)(\(builderArgList.joined(separator: ", ")))"
		
		//TODO: only generate this init if necessary
		//TODO: OR make it private and give it argument names that will prevent it from overriding other initializers
		//TODO: also, maybe give the class some mechanism for running any post-initialization steps? (maybe as an optional argument in the annotation?
		let generatedInit: DeclSyntax = """
init(\(raw: initArgList.joined(separator: ", "))) {
\(raw: initAssignmentList.joined(separator: "\n"))
}
"""
		
		let generatedBuilder: DeclSyntax = """
class Builder {
\(raw: builderMemberList.joined(separator: "\n"))

func build() -> \(raw: type)? {
	\(raw: builderContent)
}
}
"""
		
		return [generatedInit, generatedBuilder]
	}
}

@main
struct BuilderMacroPlugin: CompilerPlugin {
	let providingMacros: [Macro.Type] = [
		BuilderMacroImpl.self,
	]
}
