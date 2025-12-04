public extension String {
	func addConsoleEffects(_ effects: ConsoleEffect...) -> String {
		return "\(ConsoleCodes.codeStart)\(effects.map { $0.code }.joined(separator: ";"))m\(self)\(ConsoleCodes.reset)"
	}
	
	enum ConsoleEffect {
		case foregroundColor(color: ConsoleColor)
		case backgroundColor(color: ConsoleColor)
		
		var code: String {
			return switch self {
				case .foregroundColor(let color):
					color.foregroundCode
				case .backgroundColor(let color):
					color.backgroundCode
			}
		}
	}
	
	enum ConsoleColor {
		case fourBit(color: FourBitConsoleColor)
		case eightBit(code: UInt8)
		case trueColor(r: UInt8, g: UInt8, b: UInt8)
		
		var foregroundCode: String {
			return switch self {
				case .fourBit(let color):
					"\(color.foregroundCode)"
				case .eightBit(let code):
					"38;5;\(code)"
				case .trueColor(let r, let g, let b):
					"38;2;\(r);\(g);\(b)"
			}
		}
		
		var backgroundCode: String {
			return switch self {
				case .fourBit(let color):
					"\(color.backgroundCode)"
				case .eightBit(let code):
					"48;5;\(code)"
				case .trueColor(let r, let g, let b):
					"48;2;\(r);\(g);\(b)"
			}
		}
	}
	
	enum FourBitConsoleColor {
		case black
		case red
		case green
		case yellow
		case blue
		case magenta
		case cyan
		case white
		case brightBlack
		case brightRed
		case brightGreen
		case brightYellow
		case brightBlue
		case brightMagenta
		case brightCyan
		case brightWhite
		
		var foregroundCode: Int {
			return switch self {
				case .black:
					30
				case .red:
					31
				case .green:
					32
				case .yellow:
					33
				case .blue:
					34
				case .magenta:
					35
				case .cyan:
					36
				case .white:
					37
				case .brightBlack:
					90
				case .brightRed:
					91
				case .brightGreen:
					92
				case .brightYellow:
					93
				case .brightBlue:
					94
				case .brightMagenta:
					95
				case .brightCyan:
					96
				case .brightWhite:
					97
			}
		}
		
		var backgroundCode: Int {
			return switch self {
				case .black:
					40
				case .red:
					41
				case .green:
					42
				case .yellow:
					43
				case .blue:
					44
				case .magenta:
					45
				case .cyan:
					46
				case .white:
					47
				case .brightBlack:
					100
				case .brightRed:
					101
				case .brightGreen:
					102
				case .brightYellow:
					103
				case .brightBlue:
					104
				case .brightMagenta:
					105
				case .brightCyan:
					106
				case .brightWhite:
					107
			}
		}
	}
}

public struct ConsoleCodes {
	public static let codeStart = "\u{001B}["
	public static let reset = "\(codeStart)0m"
	
	private init() {}
}
