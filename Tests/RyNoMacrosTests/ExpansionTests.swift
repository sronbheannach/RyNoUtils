import SwiftSyntax
import SwiftSyntaxBuilder
import SwiftSyntaxMacros
import SwiftSyntaxMacrosTestSupport
import XCTest

// Macro implementations build for the host, so the corresponding module is not available when cross-compiling. Cross-compiled tests may still make use of the macro itself in end-to-end tests.
#if canImport(RyNoMacros)
import CreationViewMacroImpl

let testMacros: [String: Macro.Type] = [
	"WithCreationView": CreationViewMacro.self,
]
#endif

final class TestMacroTests: XCTestCase {
	func testMacro() throws {
		#if canImport(RyNoMacros)
		assertMacroExpansion(
			"""
			class SomeTestClass {
			}

			@WithCreationView
			fileprivate class CreationViewTestClass {
				@CreationViewField let var1: String
				let var2: String?, var4: String
				@CreationViewField let var3: String
				let var5 = "asdf"
				let var6 = SomeTestClass()

				init() {
					var1 = ""
				}
			}
			""",
			expandedSource: """
			fileprivate class CreationViewTestClass {
				@CreationViewField let var1: String
				let var2: String
				@CreationViewField let var3: String

				init() {
					var1 = ""
				}
			}
			""",
			macros: testMacros
		)
		#else
		throw XCTSkip("macros are only supported when running tests for the host platform")
		#endif
	}
}
