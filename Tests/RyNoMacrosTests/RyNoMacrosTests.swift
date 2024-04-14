import XCTest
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

@builder
fileprivate class BuilderTester {
	let var1: String
	let var2: Int
	let var3: BuilderTesterNested
	let var4: BuilderTesterStruct
}

@builder
fileprivate class BuilderTesterNils {
	let var1: String
	let var2: Int
	let var3: String?
	var var4: Int?
}

@withErrors("anError1", "anError2")
fileprivate class ErrorTestClass {
	func throws1() throws {
		throw ErrorTestClassError.anError1
	}
	
	func throws2() throws {
		throw ErrorTestClassError.anError2
	}
}

final class RyNoMacrosTests: XCTestCase {
	func testBuilderMacro_SuccessfulBuildWithoutOptionals() throws {
		let tb = BuilderTester.Builder()
		
		let uuid = UUID()
		
		tb.var1 = "a test string"
		tb.var2 = 5
		tb.var3 = BuilderTesterNested(clVar1: "nested 1", clVar2: 5.8)
		tb.var4 = BuilderTesterStruct(stVar1: "nested 2", stVar2: 9, stVar3: uuid)
		
		let builtObj = tb.build()!
		
		XCTAssertEqual(builtObj.var1, "a test string")
		XCTAssertEqual(builtObj.var2, 5)
		XCTAssertEqual(builtObj.var3.clVar1, "nested 1")
		XCTAssertEqual(builtObj.var3.clVar2, 5.8)
		XCTAssertEqual(builtObj.var4.stVar1, "nested 2")
		XCTAssertEqual(builtObj.var4.stVar2, 9)
		XCTAssertEqual(builtObj.var4.stVar3.uuidString, uuid.uuidString)
	}
	
	func testBuilderMacro_UnsuccessfulBuild() throws {
		let tb = BuilderTester.Builder()
		
		tb.var1 = "a test string"
		tb.var2 = 5
		tb.var3 = BuilderTesterNested(clVar1: "nested 1", clVar2: 5.8)
		
		XCTAssertNil(tb.build())
	}
	
	func testBuilderMacro_SuccessfulBuildWithOptionals() throws {
		let tb = BuilderTesterNils.Builder()
		
		tb.var1 = "a test string"
		tb.var2 = 5
		tb.var3 = "an optional string"
		
		let builtObj = tb.build()!
		
		XCTAssertEqual(builtObj.var1, "a test string")
		XCTAssertEqual(builtObj.var2, 5)
		XCTAssertEqual(builtObj.var3, "an optional string")
		XCTAssertNil(builtObj.var4)
	}
	
	func testPlaceholderMacro() throws {
		let value = #placeholder("a value", forValueOf: "test")
		
		XCTAssertEqual(value, "a value")
		
		let aStruct = #placeholder(BuilderTesterStruct(stVar1: "a string", stVar2: 7, stVar3: UUID()), forValueOf: "test")
		
		XCTAssertEqual(aStruct.stVar1, "a string")
	}
	
	func testErrorMacro() throws {
		let c = ErrorTestClass()
		
		do {
			try c.throws1()
			//c.throws1 is supposed to throw an error, so if it doesn't, the test fails
			XCTFail("c.thorws1 did not throw an error")
		}
		catch ErrorTestClass.ErrorTestClassError.anError1 {
			//Success, do nothing
		}
		catch {
			//We got the wrong error
			XCTFail("c.thorws1 threw an error, but it was the wrong one")
		}
		
		do {
			try c.throws2()
			//c.throws1 is supposed to throw an error, so if it doesn't, the test fails
			XCTFail("c.thorws2 did not throw an error")
		}
		catch ErrorTestClass.ErrorTestClassError.anError1 {
			//We got the wrong error
			XCTFail("c.thorws2 threw an error, but it was the wrong one")
		}
		catch ErrorTestClass.ErrorTestClassError.anError2 {
			//Success, do nothing
		}
		catch {
			//We got the wrong error
			XCTFail("c.thorws2 threw an error, but it was the wrong one")
		}
	}
}
