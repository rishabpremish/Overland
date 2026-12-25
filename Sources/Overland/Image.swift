struct Image {
   let width: Int
   let height: Int
   var pixels: [Float]

   init(width: Int, height: Int, pixels: [Float]) {
      precondition(width > 0, "Width must be positive")
      precondition(height > 0, "Height must be positive")
      precondition(pixels.count == width * height)

      self.width = width
      self.height = height
      self.pixels = pixels
   }

   // Helper method
   private func getIndex(x: Int, y: Int) -> Int {
      precondition(
         x < width && y < height && x >= 0 && y >= 0, "Ensure x and y are in the range of the image"
      )
      return (y * width) + x
   }
   func getPixel(x: Int, y: Int) -> Float {
      return pixels[getIndex(x: x, y: y)]
   }

   mutating func setPixel(x: Int, y: Int, value: Float) {
      pixels[getIndex(x: x, y: y)] = value
   }

}
