import SwiftSyntax

public extension PatternBindingSyntax {
	func getVariableName() -> String? {
		return self.pattern.as(IdentifierPatternSyntax.self)?.identifier.text
	}
	
	private func extractTypeName(from typeSyn: TypeSyntax) -> String? {
		if let arrayType = typeSyn.as(ArrayTypeSyntax.self) {
			guard let elementType = arrayType.element.as(IdentifierTypeSyntax.self) else {
				return nil
			}
			return "[\(elementType.name.text)]"
		}
		else {
			return typeSyn.as(IdentifierTypeSyntax.self)?.name.text
		}
	}
	
	func getVariableType() -> String? {
		guard let typeAnnotation = self.typeAnnotation?.as(TypeAnnotationSyntax.self) else {
			return nil
		}
		
		if let optionalType = typeAnnotation.type.as(OptionalTypeSyntax.self) {
			return extractTypeName(from: optionalType.wrappedType)
		}
		else {
			return extractTypeName(from: typeAnnotation.type)
		}
	}
	
	func isOptional() -> Bool? {
		return self.typeAnnotation?.as(TypeAnnotationSyntax.self)?.type.as(OptionalTypeSyntax.self) != nil
	}
}
