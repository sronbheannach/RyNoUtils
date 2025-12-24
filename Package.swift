// swift-tools-version: 6.2
// The swift-tools-version declares the minimum version of Swift required to build this package.

import PackageDescription
import CompilerPluginSupport

let package = Package(
    name: "RyNoUtils",
	platforms: [.macOS(.v14), .iOS(.v17), .tvOS(.v17), .watchOS(.v10), .macCatalyst(.v14)],
    products: [
        // Products define the executables and libraries a package produces, making them visible to other packages.
        .library(
            name: "RyNoUtils",
            targets: [
				"RyNoUtils",
				"RyNoMacros",
			]),
    ],
	dependencies: [
		.package(url: "https://github.com/apple/swift-syntax.git", from: "602.0.0"),
	],
    targets: [
		// Targets are the basic building blocks of a package, defining a module or a test suite.
		// Targets can depend on other targets in this package and products from dependencies.
		.target(name: "RyNoUtils"),
		.target(name: "RyNoMacroUtils", dependencies: [.product(name: "SwiftSyntax", package: "swift-syntax")]),
		.macro(
			name: "BuilderMacroImpl",
			dependencies: [
				"RyNoMacroUtils",
				.product(name: "SwiftSyntax", package: "swift-syntax"),
				.product(name: "SwiftSyntaxMacros", package: "swift-syntax"),
				.product(name: "SwiftCompilerPlugin", package: "swift-syntax"),
			]
		),
		.macro(
			name: "PlaceholderImpl",
			dependencies: [
				.product(name: "SwiftSyntax", package: "swift-syntax"),
				.product(name: "SwiftSyntaxMacros", package: "swift-syntax"),
				.product(name: "SwiftCompilerPlugin", package: "swift-syntax"),
			]
		),
		.macro(
			name: "HexColorLiteralImpl",
			dependencies: [
				.product(name: "SwiftSyntax", package: "swift-syntax"),
				.product(name: "SwiftSyntaxMacros", package: "swift-syntax"),
				.product(name: "SwiftCompilerPlugin", package: "swift-syntax"),
			]
		),
		.target(name: "RyNoMacros", dependencies: ["BuilderMacroImpl","PlaceholderImpl","HexColorLiteralImpl"]),
        .testTarget(
            name: "RyNoUtilsTests",
            dependencies: ["RyNoUtils"]),
		.testTarget(
			name: "RyNoMacrosTests",
			dependencies: [
				"RyNoMacroUtils",
				"RyNoMacros",
				.product(name: "SwiftSyntaxMacrosTestSupport", package: "swift-syntax"),
			]
		),
		.testTarget(
			name: "MacroExpansionTests",
			dependencies: [
				"RyNoMacroUtils",
				"RyNoMacros",
				.product(name: "SwiftCompilerPlugin", package: "swift-syntax"),
				.product(name: "SwiftSyntaxMacrosTestSupport", package: "swift-syntax"),
			]
		)
    ]
)
