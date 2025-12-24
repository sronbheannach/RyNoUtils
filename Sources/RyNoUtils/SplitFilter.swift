import Foundation

public extension Sequence {
	func splitFilter(_ isInFirstArray: (Element) -> Bool) -> ([Element], [Element]) {
		var first: [Element] = [], second: [Element] = []
		
		for element in self {
			if isInFirstArray(element) {
				first.append(element)
			}
			else {
				second.append(element)
			}
		}
		
		return (first, second)
	}
}
