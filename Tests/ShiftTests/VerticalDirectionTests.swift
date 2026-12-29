import XCTest
import SwiftUI
@testable import Shift

final class VerticalDirectionTests: XCTestCase {
    @MainActor
    func testVerticalDirectionsMoveTowardNamedEdge() throws {
        guard #available(macOS 13, iOS 16, tvOS 16, watchOS 9, *) else {
            throw XCTSkip("ImageRenderer requires a newer OS")
        }

        let marker = Color.red.frame(width: 10, height: 10)
        let top = VStack { marker; Spacer() }
        let bottom = VStack { Spacer(); marker }

        XCTAssertEqual(try pixels(marker.shift(.up)), try pixels(top))
        XCTAssertEqual(try pixels(marker.shift(.down)), try pixels(bottom))
        XCTAssertNotEqual(try pixels(top), try pixels(bottom))
    }

    @available(macOS 13, iOS 16, tvOS 16, watchOS 9, *)
    @MainActor
    private func pixels<V: View>(_ view: V) throws -> Data {
        let renderer = ImageRenderer(content: view.frame(width: 100, height: 100).background(Color.black))
        renderer.scale = 1
        let image = try XCTUnwrap(renderer.cgImage)
        return try XCTUnwrap(image.dataProvider?.data) as Data
    }
}
