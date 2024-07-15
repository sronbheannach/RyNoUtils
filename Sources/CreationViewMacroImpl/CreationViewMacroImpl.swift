import SwiftCompilerPlugin
import SwiftSyntax
import SwiftSyntaxBuilder
import SwiftSyntaxMacros
import SwiftDiagnostics
import RyNoMacroUtils

public struct CreationViewMacro: MemberMacro {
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
			context.diagnose(Diagnostic(node: node, message: CreationViewMacroDiagnostic.invalidDeclarationType))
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
					  let propertyName = binding.getVariableName() else {
					//TODO: add diagnostic message here
					continue
				}
				guard binding.typeAnnotation != nil else {
					context.diagnose(Diagnostic(node: binding, message: CreationViewMacroDiagnostic.missingTypeAnnotation(forVar: propertyName)))
					continue
				}
				
				guard let propertyType = binding.getVariableType(),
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
		
		for member in members {
			guard let variableDeclSyntax = member.decl.as(VariableDeclSyntax.self),
				  variableDeclSyntax.attributes.containsAttr(withName: "CreationViewField") else {
				continue
			}
			
			let bindings = member.decl.as(VariableDeclSyntax.self)?.bindings
			let propertyName = bindings?.first?.pattern.as(IdentifierPatternSyntax.self)?.identifier.text
			var propertyType = bindings?.first?.typeAnnotation?.as(TypeAnnotationSyntax.self)?.type.as(IdentifierTypeSyntax.self)?.name.text
			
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
		
		let view: DeclSyntax = """
public struct CreationView: View {
	var body: some View {
		Text("aaaa")
	}
}
"""
		
		return [view]
		
		
		
		/*var builderContent = ""
		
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
		
		return [generatedInit, generatedBuilder]*/
	}
}

public struct CreationViewFieldMacro: PeerMacro {
	public static func expansion(of node: SwiftSyntax.AttributeSyntax, providingPeersOf declaration: some SwiftSyntax.DeclSyntaxProtocol, in context: some SwiftSyntaxMacros.MacroExpansionContext) throws -> [SwiftSyntax.DeclSyntax] {
		return []
	}
	
	
}

extension AttributeListSyntax {
	func containsAttr(withName name: String) -> Bool {
		return self.contains(where: { $0.as(AttributeSyntax.self)?.attributeName.as(IdentifierTypeSyntax.self)?.name.text == name })
	}
}

enum CreationViewMacroDiagnostic: DiagnosticMessage {
	case missingTypeAnnotation(forVar: String)
	case invalidDeclarationType

	var severity: DiagnosticSeverity { return .error }

	var message: String {
		switch self {
			case .missingTypeAnnotation(let variable):
				return "'@CreationViewField' requires that the variable has a type annotation"
			case .invalidDeclarationType:
				return "'@WithCreationView' can only be applied to a 'struct' or a 'class'"
		}
	}

	var diagnosticID: MessageID {
		switch self {
			case .missingTypeAnnotation:
				MessageID(domain: "RyNoMacros", id: "missing_type_annotation")
			case .invalidDeclarationType:
				MessageID(domain: "RyNoMacros", id: "invalid_declaration_type")
		}
	}
}

@main
struct BuilderMacroPlugin: CompilerPlugin {
	let providingMacros: [Macro.Type] = [
		CreationViewMacro.self,
		CreationViewFieldMacro.self,
	]
}
