import CLibRaw
import Foundation

enum RawImageLoaderError: Error {
    case initializationFailed
    case openFileFailed
    case unpackFailed
    case unsupportedPixelFormat
    case invalidDimensions
}

struct RawImageLoader {
    static func load(url: URL) throws -> Image {
        guard let raw = libraw_init(0) else {
            throw RawImageLoaderError.initializationFailed
        }
        defer {
            libraw_close(raw)
        }
        let result = libraw_open_file(raw, url.path)
        guard result == 0 else {
            throw RawImageLoaderError.openFileFailed
        }
        let unpackResult = libraw_unpack(raw)
        guard unpackResult == 0 else {
            throw RawImageLoaderError.unpackFailed
        }

        let rawWidth = Int(raw.pointee.sizes.raw_width)
        let rawHeight = Int(raw.pointee.sizes.raw_height)
        guard let rawPixels = raw.pointee.rawdata.raw_image else {
            throw RawImageLoaderError.unsupportedPixelFormat
        }

        let bytesPerRow = Int(raw.pointee.sizes.raw_pitch)
        let pixelsPerRow = bytesPerRow / 2

        guard rawWidth > 0 && rawHeight > 0 && bytesPerRow % 2 == 0 && pixelsPerRow >= rawWidth
        else {
            throw RawImageLoaderError.invalidDimensions
        }
        var pixels: [Float] = []

        for row in 0..<rawHeight {
            for column in 0..<rawWidth {
                let index = row * pixelsPerRow + column
                let value = Float(rawPixels[index])
                pixels.append(value)
            }
        }

        return Image(width: rawWidth, height: rawHeight, pixels: pixels)
    }
}
