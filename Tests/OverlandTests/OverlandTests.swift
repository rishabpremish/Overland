import Testing
@testable import Overland

@Test func example() async throws {
    // Write your test here and use APIs like `#expect(...)` to check expected conditions.
    // Swift Testing Documentation
    // https://developer.apple.com/documentation/testing
}

@Test func testImageInitilization() {
    let image =  Image(width: 3, height: 2, pixels: [10, 20, 30, 40, 50, 60])
    #expect(image.width == 3);
    #expect(image.height == 2);
    #expect(image.pixels == [10, 20, 30, 40, 50, 60])

}

@Test func testGetPixel() {
    let image =  Image(width: 3, height: 2, pixels: [10, 20, 30, 40, 50, 60])
    #expect(image.getPixel(x: 0, y: 0) == 10)
    #expect(image.getPixel(x: 1, y: 0) == 20)
    #expect(image.getPixel(x: 2, y: 0) == 30)
    #expect(image.getPixel(x: 0, y: 1) == 40)
    #expect(image.getPixel(x: 1, y: 1) == 50)
    #expect(image.getPixel(x: 2, y: 1) == 60)
}

@Test func setPixel() {
    var image =  Image(width: 3, height: 2, pixels: [10, 20, 30, 40, 50, 60])
    image.setPixel(x: 2, y: 0, value: 15)
    #expect(image.getPixel(x: 2, y: 0) == 15)
    #expect(image.pixels == [10, 20, 15, 40, 50, 60])
}