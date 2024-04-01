import XCTest
@testable import RyNoUtils

final class RyNoUtilsTests: XCTestCase {
    func testSplitFilter() throws {
		let array = [1, 3, 4, 6, 9, 10, 12, 15]
		
		let (even, odd) = array.splitFilter { $0 % 2 == 0 }
		
		XCTAssert(even.contains(4))
		XCTAssert(even.contains(6))
		XCTAssert(even.contains(10))
		XCTAssert(even.contains(12))
		
		XCTAssert(odd.contains(1))
		XCTAssert(odd.contains(3))
		XCTAssert(odd.contains(9))
		XCTAssert(odd.contains(15))
    }
	
	func testComparisonOperators() throws {
		XCTAssertTrue(43 ≥ 1)
		XCTAssertTrue(4 ≤ 6)
		XCTAssertTrue(4 ≠ 6)
		
		XCTAssertFalse(4 ≥ 6)
		XCTAssertFalse(9 ≤ 5)
		XCTAssertFalse(4 ≠ 4)
	}
	
	func testIntRangeClamping() throws {
		let lowerBound = 3
		let upperBound = 7
		
		let range = lowerBound...upperBound
		
		for i in 1...10 {
			if i < lowerBound {
				XCTAssert(range.clamping(value: i) == lowerBound)
			}
			else if i > upperBound {
				XCTAssert(range.clamping(value: i) == upperBound)
			}
			else {
				XCTAssert(range.clamping(value: i) == i)
			}
		}
		
	}
	
	func testFloatRangeClamping() throws {
		let lowerBound = Float(3.1)
		let upperBound = Float(7)
		
		let range = lowerBound...upperBound
		
		for i in 1...10 {
			for j in 0...9 {
				let floatVal = Float("\(i).\(j)")!
				
				if floatVal < lowerBound {
					XCTAssert(range.clamping(value: floatVal) == lowerBound)
				}
				else if floatVal > upperBound {
					XCTAssert(range.clamping(value: floatVal) == upperBound)
				}
				else {
					XCTAssert(range.clamping(value: floatVal) == floatVal)
				}
			}
		}
	}
	
	func testDoubleRangeClamping() throws {
		let lowerBound = 3.1
		let upperBound = 7.0
		
		let range = lowerBound...upperBound
		
		for i in 1...10 {
			for j in 0...9 {
				let doubleVal = Double("\(i).\(j)")!
				
				if doubleVal < lowerBound {
					XCTAssert(range.clamping(value: doubleVal) == lowerBound)
				}
				else if doubleVal > upperBound {
					XCTAssert(range.clamping(value: doubleVal) == upperBound)
				}
				else {
					let clampedValue = range.clamping(value: doubleVal)
					XCTAssert(clampedValue == doubleVal, "\(clampedValue) ≠ \(doubleVal)")
				}
			}
		}
	}
	
	func testDictionaryInitializers() throws {
		struct ArrayItem: Equatable {
			let id: UUID
			let aString: String
			let anInt: Int
			
			static func ==(lhs: ArrayItem, rhs: ArrayItem) -> Bool {
				return lhs.id == rhs.id && lhs.aString == rhs.aString && lhs.anInt == rhs.anInt
			}
		}
		
		let randChars = "1234567890qwertyuiopasdfghjklzxcvbnm,. "
		let strLen = 2...40
		let intRange = 1...1000
		
		let items = [
			ArrayItem(id: UUID(), aString: String.random(fromCharacters: randChars, lengthIn: strLen), anInt: Int.random(in: intRange)),
			ArrayItem(id: UUID(), aString: String.random(fromCharacters: randChars, lengthIn: strLen), anInt: Int.random(in: intRange)),
			ArrayItem(id: UUID(), aString: String.random(fromCharacters: randChars, lengthIn: strLen), anInt: Int.random(in: intRange)),
			ArrayItem(id: UUID(), aString: String.random(fromCharacters: randChars, lengthIn: strLen), anInt: Int.random(in: intRange)),
			ArrayItem(id: UUID(), aString: String.random(fromCharacters: randChars, lengthIn: strLen), anInt: Int.random(in: intRange)),
		]
		
		let td1 = Dictionary(mapping: items, keyedWith: \.id)
		let td2 = Dictionary(mapping: items, keyedWith: \.aString)
		let td3 = Dictionary(mapping: items, keyedWith: \.anInt)
		
		let td4 = Dictionary(mapping: items, by: { "\($0.anInt) - \($0.aString)" })
		
		for item in items {
			XCTAssertEqual(item.id, td1[item.id]?.id)
			XCTAssertEqual(item.id, td2[item.aString]?.id)
			XCTAssertEqual(item.id, td3[item.anInt]?.id)
			XCTAssertEqual(item.id, td4["\(item.anInt) - \(item.aString)"]?.id)
		}
	}
	
	func testStringRandomFromCharacters() throws {
		XCTAssertEqual("", String.random(fromCharacters: "", length: 120391837))
		XCTAssertEqual("", String.random(fromCharacters: "", lengthIn: 20...40))
		
		let someMultibyteChars = "Иह𐍈한"
		
		let string1 = String.random(fromCharacters: someMultibyteChars, lengthIn: 1...8)
		
		for character in string1 {
			XCTAssertTrue(someMultibyteChars.contains(character))
		}
		
		XCTAssertEqual(someMultibyteChars.contains("p"), string1.contains("p"))
		
		//Testing lengths
		for _ in 1...200 {
			let length = Int.random(in: 1...1000)
			let tString = String.random(fromCharacters: "qwertyuiopasdfghjklzxcvbnm", length: length)
			
			XCTAssertEqual(length, tString.count)
		}
		
		for _ in 1...200 {
			let lowerBound = Int.random(in: 1...500)
			let upperBound = Int.random(in: 501...1000)
			let tString = String.random(fromCharacters: "qwertyuiopasdfghjklzxcvbnm", lengthIn: lowerBound...upperBound)
			
			XCTAssertTrue(lowerBound ≤ tString.count && tString.count ≤ upperBound)
		}
		
		//Testing lengths with multibyte characters
		for _ in 1...200 {
			let length = Int.random(in: 1...1000)
			let tString = String.random(fromCharacters: someMultibyteChars, length: length)
			
			XCTAssertEqual(length, tString.count)
		}
		
		for _ in 1...200 {
			let lowerBound = Int.random(in: 1...500)
			let upperBound = Int.random(in: 501...1000)
			let tString = String.random(fromCharacters: someMultibyteChars, lengthIn: lowerBound...upperBound)
			
			XCTAssertTrue(lowerBound ≤ tString.count && tString.count ≤ upperBound)
		}
		
		let bigSet = String.from(codepointRange: 0x20...0xFFFF)
		
		for _ in 1...10 {
			//Just run this and make sure no unhandled errors happen
			_ = String.random(fromCharacters: bigSet, lengthIn: 500...1000)
		}
	}
}
