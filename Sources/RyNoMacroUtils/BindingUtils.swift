import SwiftSyntax

public extension PatternBindingSyntax {
	func getVariableName() -> String? {
		return self.pattern.as(IdentifierPatternSyntax.self)?.identifier.text
	}
	
	func getVariableType() -> String? {
		guard let typeAnnotation = self.typeAnnotation?.as(TypeAnnotationSyntax.self) else {
			return nil
		}
		
		if let optionalType = typeAnnotation.type.as(OptionalTypeSyntax.self) {
			return optionalType.wrappedType.description
		}
		else {
			return typeAnnotation.type.description
		}
	}
	
	func isOptional() -> Bool? {
		return self.typeAnnotation?.as(TypeAnnotationSyntax.self)?.type.as(OptionalTypeSyntax.self) != nil
	}
}
