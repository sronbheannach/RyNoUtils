import Foundation

public extension Dictionary {
	init<Seq>(mapping sequence: Seq, keyedWith: KeyPath<Value, Key>) where Value == Seq.Element, Seq: Sequence {
		self.init()
		
		for item in sequence {
			self[item[keyPath: keyedWith]] = item
		}
	}
	
	init<Seq>(mapping sequence: Seq, by keyFunc: (Seq.Element) -> Key) where Value == Seq.Element, Seq: Sequence {
		self.init()
		
		for item in sequence {
			self[keyFunc(item)] = item
		}
	}
}
