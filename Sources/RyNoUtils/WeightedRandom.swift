public class WeightedRandomCollection<Element>: ExpressibleByArrayLiteral {
	public typealias ArrayLiteralElement = (Element, Int)
	
	private var range: WrcRange!
	private var collection: [Int: WrcElement<Element>]
	private var lastSelection: WrcElement<Element>? = nil
	public var recalculationStrategy: WeightRecalculationStrategy = .none
	
	public convenience init(fromCollection collection: any Collection<Element>, calculatingWeightsBy weightFunc: (Element) -> Int) {
		self.init(items: collection.map { ($0, weightFunc($0)) })
	}
	
	public required init(arrayLiteral values: (Element, Int)...) {
		var collection: [Int: WrcElement<Element>] = [:]
		var index = 0
		
		for item in values {
			collection[index] = WrcElement(id: index, weight: item.1, value: item.0)
			
			index += 1
		}
		
		self.collection = collection
		updateRange()
	}
	
	public init(items: [(value: Element, weight: Int)]) {
		var collection: [Int: WrcElement<Element>] = [:]
		var index = 0
		
		for item in items {
			collection[index] = WrcElement(id: index, weight: item.1, value: item.0)
			
			index += 1
		}
		
		self.collection = collection
		updateRange()
	}
	
	public func getElement() throws -> Element {
		guard !collection.isEmpty else {
			throw Error.emptyCollection
		}
		
		guard let selectedId = range.randomItem(),
			  let selected = collection[selectedId] else {
			throw Error.couldNotGenerateRandomNumber
		}
		
		lastSelection = selected
		recalculationStrategy.recalculate(collection: self)
		
		return selected.value
	}
	
	//TODO: Add element
	
	//TODO: Modify weights
	
	public enum WeightRecalculationStrategy {
		case none
		case incrementNonSelected
		case custom(recalcFunction: (Element, Int, Element?) -> Int)
		
		func recalculate(collection: WeightedRandomCollection) {
			switch self {
				case .none:
					return
				case .incrementNonSelected:
					var newCollection: [Int: WrcElement<Element>] = [:]
					//It doesn't make sense to recalculate if we haven't made a selection
					guard let lastSelectionId = collection.lastSelection?.id else {
						return
					}
					
					for item in collection.collection.values {
						let newWeight = item.id == lastSelectionId ? 1 : (item.weight + 1)
						newCollection[item.id] = WrcElement(id: item.id, weight: newWeight, value: item.value)
					}
					
					collection.collection = newCollection
					collection.updateRange()
				case .custom(let recalcFunction):
					for _ in 0..<collection.collection.count {
						var newCollection: [Int: WrcElement<Element>] = [:]
						
						for item in collection.collection.values {
							let newWeight = recalcFunction(item.value, item.weight, collection.lastSelection?.value)
							newCollection[item.id] = WrcElement(id: item.id, weight: newWeight, value: item.value)
						}
					}
			}
		}
	}
	
	private func updateRange() {
		self.range = WrcRange(fromCollection: collection.map { (id: $0.key, weight: $0.value.weight) })
	}
	
	public enum Error: Swift.Error {
		case couldNotGenerateRandomNumber
		case emptyCollection
		
		public func description() -> String {
			return switch self {
				case .couldNotGenerateRandomNumber:
					"An error occurred when trying to generate a random number"
				case .emptyCollection:
					"Cannot choose an item from an empty collection"
			}
		}
	}
	
	private struct WrcElement<T> {
		let id: Int
		let weight: Int
		let value: T
	}
}

fileprivate struct WrcRange {
	let fullRange: ClosedRange<Int>
	let selectionRanges: [(id: Int, range: ClosedRange<Int>)]
	
	init(fromCollection collection: [(id: Int, weight: Int)]) {
		var ranges: [(id: Int, range: ClosedRange<Int>)] = []
		
		var currentMin = -1
		var currentMax = -1
		
		for item in collection {
			guard item.weight > 0 else {
				continue
			}
			currentMin = currentMax + 1
			currentMax = currentMin + (item.weight - 1)
			
			ranges.append((id: item.id, range: currentMin...currentMax))
		}
		
		fullRange = 0...currentMax
		selectionRanges = ranges
	}
	
	func randomItem() -> Int? {
		guard let selection = fullRange.randomElement() else {
			return nil
		}
		
		for range in selectionRanges {
			if range.range.contains(selection) {
				return range.id
			}
		}
		
		return nil
	}
}
