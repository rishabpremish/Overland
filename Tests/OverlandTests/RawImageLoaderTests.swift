import Foundation
import Testing

@testable import Overland

@Test func testRawImageLoading() throws {
   let url = try #require(
      Bundle.module.url(
         forResource: "P1060804",
         withExtension: "dng",
         subdirectory: "Fixtures"
      ))

   let image = try ImageLoader.load(url: url)
   #expect(image.width == 6028)
   #expect(image.height == 4016)
   #expect(!image.pixels.isEmpty)
   #expect(image.pixels.count == image.width * image.height)
}

@Test func testPixelValues() throws {
   let url = try #require(
      Bundle.module.url(
         forResource: "P1060804",
         withExtension: "dng",
         subdirectory: "Fixtures"
      )
   )

   let image = try ImageLoader.load(url: url)

   #expect(image.getPixel(x: 0, y: 0) == 842)
   #expect(image.getPixel(x: 1, y: 0) == 1539)
   #expect(image.getPixel(x: 6027, y: 0) == 758)
   #expect(image.getPixel(x: 0, y: 1) == 1542)
   #expect(image.getPixel(x: 100, y: 100) == 1231)
   #expect(image.getPixel(x: 3000, y: 2000) == 577)
   #expect(image.getPixel(x: 3001, y: 2000) == 675)
   #expect(image.getPixel(x: 6027, y: 4015) == 513)
}

@Test func testUnsupportedFormat() {
   let url = URL(fileURLWithPath: "/sample.txt")

   #expect(throws: ImageLoaderError.unsupportedFileFormat) {
      try ImageLoader.load(url: url)
   }
}
