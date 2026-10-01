import Testing
import Foundation
@testable import RyNoMacros

fileprivate class BuilderTesterNested {
	var clVar1: String
	var clVar2: Double
	
	init(clVar1: String, clVar2: Double) {
		self.clVar1 = clVar1
		self.clVar2 = clVar2
	}
}

fileprivate struct BuilderTesterStruct {
	var stVar1: String
	var stVar2: Int
	var stVar3: UUID
}

//TODO: Figure out why these are broken now
 /*
@Builder
fileprivate class BuilderTester {
	let var1: String
	let var2: Int
	let var3: BuilderTesterNested
	let var4: BuilderTesterStruct
}

@Builder
fileprivate class BuilderTesterNils {
	let var1: String
	let var2: Int
	let var3: String?
	var var4: Int?
}

@Builder
fileprivate struct BuilderStruct {
	let var1: String
	let var2: Int
}

@Builder
fileprivate struct BuilderTestArray {
	let var1: [String]
}

@Builder
fileprivate class BuilderTestDictionary {
	let var1: [String: String]
	let var2: [String: Int]
}*/

struct MacroTests {
	/*@Suite(.tags(.builderMacro))
	struct BuilderMacro {
		@Test("Build without optionals")
		func buildWithoutOptionals() async throws {
			let tb = BuilderTester.Builder()
			
			let uuid = UUID()
			
			tb.var1 = "a test string"
			tb.var2 = 5
			tb.var3 = BuilderTesterNested(clVar1: "nested 1", clVar2: 5.8)
			tb.var4 = BuilderTesterStruct(stVar1: "nested 2", stVar2: 9, stVar3: uuid)
			
			let builtObj = tb.build()!
			
			#expect(builtObj.var1 == "a test string")
			#expect(builtObj.var2 == 5)
			#expect(builtObj.var3.clVar1 == "nested 1")
			#expect(builtObj.var3.clVar2 == 5.8)
			#expect(builtObj.var4.stVar1 == "nested 2")
			#expect(builtObj.var4.stVar2 == 9)
			#expect(builtObj.var4.stVar3.uuidString == uuid.uuidString)
		}
		
		@Test("Failed build")
		func failedBuild() async throws {
			let tb = BuilderTester.Builder()
			
			tb.var1 = "a test string"
			tb.var2 = 5
			tb.var3 = BuilderTesterNested(clVar1: "nested 1", clVar2: 5.8)
			
			#expect(tb.build() == nil)
		}
		
		@Test("Build with optionals")
		func buildWithOptionals() async throws {
			let tb = BuilderTesterNils.Builder()
			
			tb.var1 = "a test string"
			tb.var2 = 5
			tb.var3 = "an optional string"
			
			let builtObj = tb.build()!
			
			#expect(builtObj.var1 == "a test string")
			#expect(builtObj.var2 == 5)
			#expect(builtObj.var3 == "an optional string")
			#expect(builtObj.var4 == nil)
		}
		
		@Test("Builder on struct")
		func builderonStruct() async throws {
			let tb = BuilderStruct.Builder()
			
			tb.var1 = "a test string"
			tb.var2 = 5
			
			let builtObj = tb.build()!
			
			#expect(builtObj.var1 == "a test string")
			#expect(builtObj.var2 == 5)
		}
		
		@Test("Build with array")
		func buildertestArray() async throws {
			let tb = BuilderTestArray.Builder()
			
			tb.var1 = ["asd","fgh"]
			
			let builtObj = tb.build()!
			
			#expect(builtObj.var1.count == 2)
			#expect(builtObj.var1[0] == "asd")
			#expect(builtObj.var1[1] == "fgh")
		}
		
		@Test("Build with dictionary")
		func buildertestDictionary() async throws {
			let tb = BuilderTestDictionary.Builder()
			
			tb.var1 = ["a": "asd","f": "fgh"]
			tb.var2 = ["a": 1, "b": 2]
			
			let builtObj = tb.build()!
			
			#expect(builtObj.var1.count == 2)
			#expect(builtObj.var1["a"] == "asd")
			#expect(builtObj.var1["f"] == "fgh")
			
			#expect(builtObj.var2.count == 2)
			#expect(builtObj.var2["a"] == 1)
			#expect(builtObj.var2["b"] == 2)
		}
	}*/
	
	@Suite(.tags(.placeholderMacro))
	struct PlaceholderMacro {
		@Test("Placeholder passes value through")
		func testPlaceholderMacro() async throws {
			let value = #Placeholder("a value", forValueOf: "test")
			
			#expect(value == "a value")
			
			let aStruct = #Placeholder(BuilderTesterStruct(stVar1: "a string", stVar2: 7, stVar3: UUID()), forValueOf: "test")
			
			#expect(aStruct.stVar1 == "a string")
		}
	}
}

#if canImport(SwiftUI)
import SwiftUI

struct HexColorTests {
	@Suite(.tags(.hexColor))
	struct HexColorMacro {
		@Test("Color matches hex equivalent")
		func testHexColorMacro() async throws {
			let hexColor1 = #HexColor("#FF0000")
			let directColor1 = Color(red: 0xFF / 255, green: 0x00 / 255, blue: 0x00 / 255)
			
			#expect(hexColor1 == directColor1)
			
			let hexColor2 = #HexColor("#52F099")
			let directColor2 = Color(red: 0x52 / 255, green: 0xF0 / 255, blue: 0x99 / 255)
			
			#expect(hexColor2 == directColor2)
		}
	}
}
#endif

fileprivate extension Tag {
	@Tag static var placeholderMacro: Self
	@Tag static var builderMacro: Self
	@Tag static var hexColor: Self
}
