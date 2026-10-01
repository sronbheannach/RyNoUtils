import Testing
import Foundation
@testable import RyNoUtils

struct UtilsTests {
	@Suite("Split Filter", .tags(.splitFilter))
	struct SplitFilter {
		@Test("Split Filter")
		func testSplitFilter() async throws {
			let array = [1, 3, 4, 6, 9, 10, 12, 15]
			
			let (even, odd) = array.splitFilter { $0 % 2 == 0 }
			
			#expect(even.contains(4))
			#expect(even.contains(6))
			#expect(even.contains(10))
			#expect(even.contains(12))
			
			#expect(!even.contains(1))
			#expect(!even.contains(3))
			#expect(!even.contains(9))
			#expect(!even.contains(15))
			
			#expect(!odd.contains(4))
			#expect(!odd.contains(6))
			#expect(!odd.contains(10))
			#expect(!odd.contains(12))
			
			#expect(odd.contains(1))
			#expect(odd.contains(3))
			#expect(odd.contains(9))
			#expect(odd.contains(15))
		}
	}
	
	@Suite("Comparison Operators", .tags(.comparison))
	struct Comparison {
		@Test("int", arguments: [1,2,3,Int.random(in: 6...20),Int.random(in: 6...20),Int.random(in: 1000000...999999999)], [1,2,3,Int.random(in: 6...20),Int.random(in: 6...20),Int.random(in: 1000000...999999999)])
		func testInt(a: Int, b: Int) async throws {
			#expect((a ≥ b) == (a >= b))
			#expect((a ≤ b) == (a <= b))
			#expect((a ≠ b) == (a != b))
		}
		
		@Test("double", arguments: [1.1,2.0,3.847326,Double.random(in: 6...20),Double.random(in: 6...20),Double.random(in: 1000000...999999999)], [1.872,2.0,3.847326,Double.random(in: 6...20),Double.random(in: 6...20),Double.random(in: 1000000...999999999)])
		func testDouble(a: Double, b: Double) async throws {
			#expect((a ≥ b) == (a >= b))
			#expect((a ≤ b) == (a <= b))
			#expect((a ≠ b) == (a != b))
		}
		
		@Test("custom comparable", arguments: [CustomComparable("4"),CustomComparable("8"),CustomComparable("\(Int.random(in: 200...800))")], [CustomComparable("4"),CustomComparable("13"),CustomComparable("\(Int.random(in: 200...800))")])
		func testCustom(a: CustomComparable, b: CustomComparable) async throws {
			#expect((a ≥ b) == (a >= b))
			#expect((a ≤ b) == (a <= b))
			#expect((a ≠ b) == (a != b))
		}
	}
	
	@Suite("Clamping", .tags(.clamping))
	struct Clamping {
		@Test("Int clamping")
		func testIntRangeClamping() async throws {
			let lowerBound = 3
			let upperBound = 7
			
			let range = lowerBound...upperBound
			
			for i in 1...10 {
				if i < lowerBound {
					#expect(range.clamping(value: i) == lowerBound)
				}
				else if i > upperBound {
					#expect(range.clamping(value: i) == upperBound)
				}
				else {
					#expect(range.clamping(value: i) == i)
				}
			}
		}
		
		@Test("Float clamping")
		func testFloatRangeClamping() throws {
			let lowerBound = Float(3.1)
			let upperBound = Float(7)
			
			let range = lowerBound...upperBound
			
			for i in 1...10 {
				for j in 0...9 {
					let floatVal = Float("\(i).\(j)")!
					
					if floatVal < lowerBound {
						#expect(range.clamping(value: floatVal) == lowerBound)
					}
					else if floatVal > upperBound {
						#expect(range.clamping(value: floatVal) == upperBound)
					}
					else {
						#expect(range.clamping(value: floatVal) == floatVal)
					}
				}
			}
		}
		
		@Test("Double clamping")
		func testDoubleRangeClamping() throws {
			let lowerBound = 3.1
			let upperBound = 7.0
			
			let range = lowerBound...upperBound
			
			for i in 1...10 {
				for j in 0...9 {
					let doubleVal = Double("\(i).\(j)")!
					
					if doubleVal < lowerBound {
						#expect(range.clamping(value: doubleVal) == lowerBound)
					}
					else if doubleVal > upperBound {
						#expect(range.clamping(value: doubleVal) == upperBound)
					}
					else {
						let clampedValue = range.clamping(value: doubleVal)
						#expect(clampedValue == doubleVal, "\(clampedValue) ≠ \(doubleVal)")
					}
				}
			}
		}
	}
	
	@Suite("Range Intersection", .tags(.rangeIntersection))
	struct RangeIntersection {
		@Test("Overlap, left less than right")
		func testIntRangeIntersection_lltr() async throws {
			let r1 = 1...5
			let r2 = 3...7
			
			#expect((3...5) == r1.intersection(r2))
		}
		
		
		@Test("Overlap, left greater than right")
		func testIntRangeIntersection_lgtr() async throws {
			let r1 = 6...400
			let r2 = 3...7
			
			#expect((6...7) == r1.intersection(r2))
		}
		
		@Test("Overlap, left inside right")
		func testIntRangeIntersection_lir() async throws {
			let r1 = 3...7
			let r2 = 1...10
			
			#expect((3...7) == r1.intersection(r2))
		}
		
		@Test("Overlap, right inside left")
		func testIntRangeIntersection_ril() async throws {
			let r1 = 1...100
			let r2 = 30...40
			
			#expect((30...40) == r1.intersection(r2))
		}
		
		@Test("No overlap")
		func testIntRangeIntersection_no() async throws {
			let r1 = 1...10
			let r2 = 20...30
			
			#expect(nil == r1.intersection(r2))
		}
	}
	
	@Suite(.tags(.dictionaryInit))
	struct DictionaryInit {
		@Test("Dictionary initializers")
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
				#expect(item.id == td1[item.id]?.id)
				#expect(item.id == td2[item.aString]?.id)
				#expect(item.id == td3[item.anInt]?.id)
				#expect(item.id == td4["\(item.anInt) - \(item.aString)"]?.id)
			}
		}
	}
	
	@Suite(.tags(.randomStringGen))
	struct RandomStringGeneration {
		let someMultibyteChars = "Иह𐍈한"
		
		@Test("Random string generation from empty string returns empty string")
		func testStringRandomFromEmptyString() throws {
			#expect("" == String.random(fromCharacters: "", length: 120391837))
			#expect("" == String.random(fromCharacters: "", lengthIn: 20...40))
		}
		
		@Test("Random string generation from multibyte characters")
		func testStringRandomFromMultibyteCharacters() throws {
			let string1 = String.random(fromCharacters: someMultibyteChars, lengthIn: 1...8)
			
			for character in string1 {
				#expect(someMultibyteChars.contains(character))
			}
			
			#expect(someMultibyteChars.contains("p") == string1.contains("p"))
		}
		
		@Test("Random string generation ensure lengths are valid")
		func testStringRandomLengths() throws {
			for _ in 1...200 {
				let length = Int.random(in: 1...1000)
				let tString = String.random(fromCharacters: "qwertyuiopasdfghjklzxcvbnm", length: length)
				
				#expect(length == tString.count)
			}
			
			for _ in 1...200 {
				let lowerBound = Int.random(in: 1...500)
				let upperBound = Int.random(in: 501...1000)
				let tString = String.random(fromCharacters: "qwertyuiopasdfghjklzxcvbnm", lengthIn: lowerBound...upperBound)
				
				#expect((lowerBound ≤ tString.count) && (tString.count ≤ upperBound))
			}
		}
		
		@Test("Random string generation ensure multibyte lengths are valid")
		func testStringRandomMultibyteLengths() throws {
			for _ in 1...200 {
				let length = Int.random(in: 1...1000)
				let tString = String.random(fromCharacters: someMultibyteChars, length: length)
				
				#expect(length == tString.count)
			}
			
			for _ in 1...200 {
				let lowerBound = Int.random(in: 1...500)
				let upperBound = Int.random(in: 501...1000)
				let tString = String.random(fromCharacters: someMultibyteChars, lengthIn: lowerBound...upperBound)
				
				#expect((lowerBound ≤ tString.count) && (tString.count ≤ upperBound))
			}
		}
		
		@Test("Random string generation from large set of characters")
		func testStringRandomLargeSet() throws {
			let bigSet = String.from(codepointRange: 0x20...0xFFFF)
			
			for _ in 1...10 {
				//Just run this and make sure no unhandled errors happen
				_ = String.random(fromCharacters: bigSet, lengthIn: 500...1000)
			}
		}
	}
}

#if canImport(SwiftUI)
import SwiftUI

#if canImport(AppKit)
import AppKit

struct SwiftUITests {
	@Suite(.tags(.colorLuminance))
	struct ColorLuminance {
		@Test("Black has 0 for its luminance value")
		func blackHasNoLuminance() throws {
			let v = EnvironmentValues()
			let black = Color(NSColor(red: 0, green: 0, blue: 0, alpha: 1))
			#expect(0 == black.getLuminance(in: v))
		}
		
		@Test("Black has 0 for its perceived lightness value")
		func blackHasNoPercievedLightness() throws {
			let v = EnvironmentValues()
			let black = Color(NSColor(red: 0, green: 0, blue: 0, alpha: 1))
			#expect(0 == black.getPerceivedLightness(in: v))
		}
		
		@Test("White has 1 for its luminance value")
		func whiteHasFullLuminance() throws {
			let v = EnvironmentValues()
			let white = Color(NSColor(red: 1, green: 1, blue: 1, alpha: 1))
			#expect(1 == white.getLuminance(in: v))
		}
		
		@Test("White has 1 for its perceived lightness value")
		func whiteHasFullPercievedLightness() throws {
			let v = EnvironmentValues()
			let white = Color(NSColor(red: 1, green: 1, blue: 1, alpha: 1))
			#expect(100 == white.getPerceivedLightness(in: v))
		}
		
		@Test("Full red luminance")
		func fullRed() throws {
			let v = EnvironmentValues()
			let red = Color(NSColor(red: 1, green: 0, blue: 0, alpha: 1))
			#expect(0.2126 == red.getLuminance(in: v))
		}
		
		@Test("Full green luminance")
		func fullGreen() throws {
			let v = EnvironmentValues()
			let green = Color(NSColor(red: 0, green: 1, blue: 0, alpha: 1))
			#expect(0.7152 == green.getLuminance(in: v))
		}
		
		@Test("Full blue luminance")
		func fullBlue() throws {
			let v = EnvironmentValues()
			let blue = Color(NSColor(red: 0, green: 0, blue: 1, alpha: 1))
			#expect(0.0722 == blue.getLuminance(in: v))
		}
	}
}
#endif
#endif

fileprivate extension Tag {
	@Tag static var splitFilter: Self
	@Tag static var comparison: Self
	@Tag static var clamping: Self
	@Tag static var rangeIntersection: Self
	@Tag static var dictionaryInit: Self
	@Tag static var randomStringGen: Self
	@Tag static var colorLuminance: Self
}

struct CustomComparable: Comparable {
	let value: String
	
	init(_ value: String) {
		self.value = value
	}
	
	static func < (lhs: CustomComparable, rhs: CustomComparable) -> Bool {
		return (Int(lhs.value) ?? Int.max) < (Int(rhs.value) ?? Int.min)
	}
	
	static func == (lhs: CustomComparable, rhs: CustomComparable) -> Bool {
		return (Int(lhs.value) ?? Int.max) == (Int(rhs.value) ?? Int.min)
	}
}
