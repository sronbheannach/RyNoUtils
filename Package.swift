// swift-tools-version: 5.9
// The swift-tools-version declares the minimum version of Swift required to build this package.

import PackageDescription
import CompilerPluginSupport

let package = Package(
    name: "RyNoUtils",
	platforms: [.macOS(.v10_15), .iOS(.v13), .tvOS(.v13), .watchOS(.v6), .macCatalyst(.v13)],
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
		// Depend on the Swift 5.9 release of SwiftSyntax
		.package(url: "https://github.com/apple/swift-syntax.git", from: "509.0.0"),
	],
    targets: [
		// Targets are the basic building blocks of a package, defining a module or a test suite.
		// Targets can depend on other targets in this package and products from dependencies.
		.target(name: "RyNoUtils"),
		.macro(
			name: "BuilderMacroImpl",
			dependencies: [
				.product(name: "SwiftSyntaxMacros", package: "swift-syntax"),
				.product(name: "SwiftCompilerPlugin", package: "swift-syntax"),
			]
		),
		.macro(
			name: "PlaceholderImpl",
			dependencies: [
				.product(name: "SwiftSyntaxMacros", package: "swift-syntax"),
				.product(name: "SwiftCompilerPlugin", package: "swift-syntax"),
			]
		),
		.macro(
			name: "ErrorMacroImpl",
			dependencies: [
				.product(name: "SwiftSyntaxMacros", package: "swift-syntax"),
				.product(name: "SwiftCompilerPlugin", package: "swift-syntax"),
			]
		),
		.target(name: "RyNoMacros", dependencies: ["BuilderMacroImpl","PlaceholderImpl","ErrorMacroImpl"]),
        .testTarget(
            name: "RyNoUtilsTests",
            dependencies: ["RyNoUtils"]),
		.testTarget(
			name: "RyNoMacrosTests",
			dependencies: ["RyNoMacros"]),
    ]
)
