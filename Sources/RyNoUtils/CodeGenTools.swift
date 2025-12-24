public class CodeBuilder {
	private var currentIndent: IndentLevel = IndentLevel(0)
	
	var generatedLines: [String] = []
	
	func append(line: String) {
		generatedLines.append("\(currentIndent)\(line)")
	}
	
	func appendEmptyLine() {
		generatedLines.append("")
	}
	
	func build() -> String {
		return generatedLines.joined(separator: "\n")
	}
	
	func increaseIndent() {
		currentIndent = currentIndent.increment()
	}
	
	func decreaseIndent() {
		currentIndent = currentIndent.decrement()
	}
}

fileprivate struct IndentLevel: CustomStringConvertible {
	let tabCount: Int
	let indentString: String
	
	var description: String {
		return indentString
	}
	
	init(_ tabCount: Int) {
		var indentString = ""
		
		for _ in 0..<tabCount {
			indentString += "\t"
		}
		
		self.tabCount = tabCount
		self.indentString = indentString
	}
	
	func increment() -> IndentLevel {
		return IndentLevel(tabCount + 1)
	}
	
	func decrement() -> IndentLevel {
		return IndentLevel(tabCount - 1)
	}
}
