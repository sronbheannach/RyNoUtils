public extension Int {
	@inlinable
	func surroundingRange(byPercentage percent: Double) -> ClosedRange<Int> {
		let value = Int((Double(self) * (percent / 100)).rounded(.toNearestOrAwayFromZero))
		return self.surroundingRange(byValue: value)
	}
	
	@inlinable
	func surroundingRange(byValue value: Int) -> ClosedRange<Int> {
		return (self - value)...(self + value)
	}
}

public extension Double {
	@inlinable
	func surroundingRange(byPercentage percent: Double) -> ClosedRange<Double> {
		let value = self * (percent / 100)
		return self.surroundingRange(byValue: value)
	}
	
	@inlinable
	func surroundingRange(byValue value: Double) -> ClosedRange<Double> {
		return (self - value)...(self + value)
	}
}

public extension Float {
	@inlinable
	func surroundingRange(byPercentage percent: Double) -> ClosedRange<Float> {
		let value = self * Float(percent / 100)
		return self.surroundingRange(byValue: value)
	}
	
	@inlinable
	func surroundingRange(byValue value: Float) -> ClosedRange<Float> {
		return (self - value)...(self + value)
	}
}
