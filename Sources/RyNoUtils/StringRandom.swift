import Foundation

public extension String {
	static func random(fromCharacters characters: String, length: Int) -> String {
		guard !characters.isEmpty else {
			return ""
		}
		
		var output = ""
		
		for _ in 1...length {
			let position = Int.random(in: 0..<characters.count)
			let index = characters.index(characters.startIndex, offsetBy: position)
			output += "\(characters[index])"
		}
		
		return output
	}
	
	static func random(fromCharacters characters: String, lengthIn: ClosedRange<Int>) -> String {
		return random(fromCharacters: characters, length: lengthIn.randomElement() ?? lengthIn.lowerBound)
	}
	
	static func from(codepointRange: ClosedRange<Int>) -> String {
		return codepointRange.compactMap { UnicodeScalar($0) }.map { "\($0)" }.joined()
	}
}
