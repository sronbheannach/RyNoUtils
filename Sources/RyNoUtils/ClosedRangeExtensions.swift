//
//  ClosedRangeExtensions.swift
//
//
//  Created by Ryan Novak on 2024-02-25.
//

import Foundation

public extension ClosedRange where Bound == Int {
	func clamping(value: Int) -> Int {
		if self.lowerBound > value {
			return self.lowerBound
		}
		else if self.upperBound < value {
			return self.upperBound
		}
		
		return value
	}
}

public extension ClosedRange where Bound == Float {
	func clamping(value: Float) -> Float {
		if Float(self.lowerBound) > value {
			return Float(self.lowerBound)
		}
		else if Float(self.upperBound) < value {
			return Float(self.upperBound)
		}
		
		return value
	}
}

public extension ClosedRange where Bound == Double {
	func clamping(value: Double) -> Double {
		if Double(self.lowerBound) > value {
			return Double(self.lowerBound)
		}
		else if Double(self.upperBound) < value {
			return Double(self.upperBound)
		}
		
		return value
	}
}
