//
//  File.swift
//  
//
//  Created by Ryan Novak on 2024-03-27.
//

import Foundation

public extension Array {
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
