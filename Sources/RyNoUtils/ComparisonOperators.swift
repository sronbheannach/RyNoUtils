infix operator ≠ : ComparisonPrecedence
infix operator ≥ : ComparisonPrecedence
infix operator ≤ : ComparisonPrecedence

public func ≠<T: Comparable>(lhs: T, rhs: T) -> Bool {
	return lhs != rhs
}

public func ≥<T: Comparable>(lhs: T, rhs: T) -> Bool {
	return lhs >= rhs
}

public func ≤<T: Comparable>(lhs: T, rhs: T) -> Bool {
	return lhs <= rhs
}
