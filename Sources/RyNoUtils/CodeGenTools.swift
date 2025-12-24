public class CodeBuilder {
	private var currentIndent: IndentLevel = IndentLevel(0)
	
	public init() {
	}
	
	var generatedLines: [String] = []
	
	public func append(line: String) {
		generatedLines.append("\(currentIndent)\(line)")
	}
	
	public func appendEmptyLine() {
		generatedLines.append("")
	}
	
	public func appendCloseBracket() {
		decreaseIndent()
		generatedLines.append("\(currentIndent)}")
	}
	
	public func build() -> String {
		return generatedLines.joined(separator: "\n")
	}
	
	public func increaseIndent() {
		currentIndent = currentIndent.increment()
	}
	
	public func decreaseIndent() {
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
