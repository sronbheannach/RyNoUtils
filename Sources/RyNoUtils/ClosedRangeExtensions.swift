import Foundation

public extension ClosedRange where Bound: Comparable {
	func clamping(value: Bound) -> Bound {
		if self.lowerBound > value {
			return self.lowerBound
		}
		else if self.upperBound < value {
			return self.upperBound
		}
		
		return value
	}
}

public extension ClosedRange where Bound: Comparable {
	func intersection(_ other: ClosedRange<Bound>) -> ClosedRange<Bound>? {
		guard self.contains(other.lowerBound) || self.contains(other.upperBound) || other.contains(self.lowerBound) else {
			return nil
		}
		
		return (Swift.max(self.lowerBound, other.lowerBound))...(Swift.min(self.upperBound, other.upperBound))
	}
}
