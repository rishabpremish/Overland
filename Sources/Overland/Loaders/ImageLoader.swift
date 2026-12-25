import Foundation

enum ImageLoaderError: Error {
    case unsupportedFileFormat
}

struct ImageLoader {
    static func load(url: URL) throws -> Image {
        let fileExtension = url.pathExtension.lowercased()

        switch fileExtension {
        case "cr2", "cr3", "nef", "arw", "raf", "dng":
            return try RawImageLoader.load(url: url)
        default:
            throw ImageLoaderError.unsupportedFileFormat
        }
    }
}
