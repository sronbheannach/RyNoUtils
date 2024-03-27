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
}
