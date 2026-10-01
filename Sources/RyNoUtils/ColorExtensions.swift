#if canImport(SwiftUI)
import SwiftUI

//THANK YOU https://stackoverflow.com/a/56678483
public extension Color {
	func getLuminance(in env: EnvironmentValues) -> Double {
		let resolved = self.resolve(in: env)
		let r = Double(resolved.red)
		let g = Double(resolved.green)
		let b = Double(resolved.blue)
		
		let (lr, lg, lb) = valuesToLinear(r: r, g: g, b: b)
		
		return (0.2126 * lr) + (0.7152 * lg) + (0.0722 * lb)
	}
	
	func getPerceivedLightness(in env: EnvironmentValues) -> Double {
		let l = getLuminance(in: env)
		
		if l ≤ (216 / 24389) {
			 return l * (24389 / 27)
		}
		else {
			return (pow(l, (1 / 3)) * 116) - 16
		}
	}
	
	private func valuesToLinear(r: Double, g: Double, b: Double) -> (r: Double, g: Double, b: Double) {
		return (componentToLinear(component: r), componentToLinear(component: g), componentToLinear(component: b))
	}
	
	private func componentToLinear(component: Double) -> Double {
		if component ≤ 0.04045 {
			return component / 12.92
		}
		else {
			return pow((component + 0.055) / 1.055, 2.4)
		}
	}
	
	func getIdealTextColor(in env: EnvironmentValues) -> Color {
		return getPerceivedLightness(in: env) < 50 ? .white : .black
	}
}
#endif
