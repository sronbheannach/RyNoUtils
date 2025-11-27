import SwiftCompilerPlugin
import SwiftSyntax
import SwiftSyntaxBuilder
import SwiftSyntaxMacros
import SwiftDiagnostics
import RyNoMacroUtils

public struct BuilderMacroImpl: MemberMacro {
	public static func expansion(of node: AttributeSyntax,
								 providingMembersOf declaration: some DeclGroupSyntax,
								 in context: some MacroExpansionContext) throws -> [DeclSyntax] {
		let members: MemberBlockItemListSyntax
		let type: String
		
		if let classDecl = declaration.as(ClassDeclSyntax.self) {
			members = classDecl.memberBlock.members
			type = classDecl.name.text
		}
		else if let structDecl = declaration.as(StructDeclSyntax.self) {
			members = structDecl.memberBlock.members
			type = structDecl.name.text
		}
		else {
			context.diagnose(Diagnostic(node: node, message: BuilderMacroDiagnostic.invalidDeclarationType))
			return []
		}
		
		var initArgList: [String] = []
		var initAssignmentList: [String] = []
		var builderMemberList: [String] = []
		var builderArgList: [String] = []
		var builderGuardChecks: [String] = []
		
		for member in members {
			guard let variableDecl = member.decl.as(VariableDeclSyntax.self) else {
				continue
			}
			
			for binding in variableDecl.bindings {
				guard let binding = binding.as(PatternBindingSyntax.self),
					  let propertyName = binding.getVariableName()?.trimmingCharacters(in: .whitespacesAndNewlines) else {
					//TODO: add diagnostic message here
					continue
				}
				guard binding.typeAnnotation != nil else {
					context.diagnose(Diagnostic(node: binding, message: BuilderMacroDiagnostic.missingTypeAnnotation(forVar: propertyName)))
					continue
				}
				
				guard let propertyType = binding.getVariableType()?.trimmingCharacters(in: .whitespacesAndNewlines),
					  let isOptional = binding.isOptional() else {
					//TODO: add diagnostic message here
					continue
				}
				
				initArgList.append("\(propertyName): \(propertyType)\(isOptional ? "?" : "")")
				initAssignmentList.append("self.\(propertyName) = \(propertyName)")
				
				builderMemberList.append("var \(propertyName): \(propertyType)?")
				builderArgList.append("\(propertyName): \(propertyName)")
				
				if !isOptional {
					builderGuardChecks.append("let \(propertyName) = \(propertyName)")
				}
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

enum BuilderMacroDiagnostic: DiagnosticMessage {
	case missingTypeAnnotation(forVar: String)
	case invalidDeclarationType

	var severity: DiagnosticSeverity {
		switch self {
			case .missingTypeAnnotation:
				return .warning
			case .invalidDeclarationType:
				return .error
		}
	}

	var message: String {
		switch self {
			case .invalidDeclarationType:
				return "'@Builder' can only be applied to a 'struct' or a 'class'"
			case .missingTypeAnnotation(let variable):
				return "@Builder cannot automatically infer the type of variable \(variable). Add a type annotation or this variable will be skipped."
		}
	}

	var diagnosticID: MessageID {
		switch self {
			case .missingTypeAnnotation:
				return MessageID(domain: "RyNoMacros", id: "missing_type_annotation")
			case .invalidDeclarationType:
				return MessageID(domain: "RyNoMacros", id: "invalid_declaration_type")
		}
	}
}

@main
struct BuilderMacroPlugin: CompilerPlugin {
	let providingMacros: [Macro.Type] = [
		BuilderMacroImpl.self,
	]
}
