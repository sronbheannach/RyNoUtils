import SwiftSyntax
import SwiftSyntaxBuilder
import SwiftSyntaxMacros
import SwiftSyntaxMacrosTestSupport
import XCTest

// Macro implementations build for the host, so the corresponding module is not available when cross-compiling. Cross-compiled tests may still make use of the macro itself in end-to-end tests.
/*#if canImport(RyNoMacros)
import RyNoMacros
import BuilderMacroImpl
import PlaceholderImpl

let builderMacro: [String: Macro.Type] = [
	"Builder": BuilderMacroImpl.self,
]

let placeholderMacro: [String: Macro.Type] = [
	"Placeholder": PlaceholderMacro.self,
]
#endif

final class MacroExpansionTests: XCTestCase {
	func testBuilderExpansion() throws {
		#if canImport(RyNoMacros)
		assertMacroExpansion(
			"""
			@Builder
			class BuilderTestClass {
				let var1: String
				let var2: Int
				let var3: String = "asdf"
				let var4: [String], var5: [String]?
			}
			""",
			expandedSource: """
			class BuilderTestClass {
				let var1: String
				let var2: Int
				let var3: String = "asdf"
				let var4: [String], var5: [String]?

			    private init(builder: Builder) {
			        self.var1 = builder.var1!
			        self.var2 = builder.var2!
			        self.var3 = builder.var3!
			        self.var4 = builder.var4!
			        self.var5 = builder.var5
			    }

			    class Builder {
			        var var1: String?
			        var var2: Int?
			        var var3: String?
			        var var4: [String]?
			        var var5: [String]?

			        func build() -> BuilderTestClass? {
			            guard let var1 = var1, let var2 = var2, let var3 = var3, let var4 = var4 else {
			                return nil
			            }

			            return BuilderTestClass(var1: var1, var2: var2, var3: var3, var4: var4, var5: var5)
			        }
			    }
			}
			""",
			macros: builderMacro
		)
		#else
		throw XCTSkip("macros are only supported when running tests for the host platform")
		#endif
	}
	
	func testPlaceholderExpansion() throws {
		#if canImport(RyNoMacros)
		assertMacroExpansion(
			"""
			let a = #Placeholder(123, forValueOf: "Test")
			let b = #Placeholder("asdf", forValueOf: "Test 2")
			""",
			expandedSource: """
			let a = 123
			let b = "asdf"
			""",
			diagnostics: [
				DiagnosticSpec(message: "Replace placeholder with value for \"Test\"", line: 1, column: 9, severity: .warning),
				DiagnosticSpec(message: "Replace placeholder with value for \"Test 2\"", line: 2, column: 9, severity: .warning),
			],
			macros: placeholderMacro
		)
		#else
		throw XCTSkip("macros are only supported when running tests for the host platform")
		#endif
	}
}*/
