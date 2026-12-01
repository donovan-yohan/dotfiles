import CoreGraphics
import Foundation
import ImageIO
import UniformTypeIdentifiers

func refuse(_ message: String) -> Never {
    FileHandle.standardError.write(Data((message + "\n").utf8))
    exit(1)
}

let args = CommandLine.arguments
guard args.count == 5, let height = Int(args[3]), height > 0,
      args[4].utf8.count == 6, args[4].utf8.allSatisfy({ (48...57).contains($0) || (65...70).contains($0) || (97...102).contains($0) }),
      let rgb = UInt32(args[4], radix: 16) else {
    refuse("Usage: swift notch-band.swift <display-sized wallpaper PNG> <new PNG> <band height in pixels> <RGB hex in input profile>")
}
let source = URL(fileURLWithPath: args[1])
let output = URL(fileURLWithPath: args[2])
guard let imageSource = CGImageSourceCreateWithURL(source as CFURL, nil),
      let image = CGImageSourceCreateImageAtIndex(imageSource, 0, nil),
      let profile = image.colorSpace, profile.model == .rgb, height < image.height,
      let canvas = CGContext(data: nil, width: image.width, height: image.height, bitsPerComponent: 8,
                             bytesPerRow: 0, space: profile, bitmapInfo: CGImageAlphaInfo.noneSkipLast.rawValue) else {
    refuse("Expected a display-sized RGB image and a proper band height.")
}
let width = image.width
canvas.interpolationQuality = .none
canvas.setBlendMode(.copy)
canvas.draw(image, in: CGRect(x: 0, y: 0, width: width, height: image.height))
let channels = [16, 8, 0].map { CGFloat((rgb >> $0) & 255) / 255 } + [1]
guard let color = CGColor(colorSpace: profile, components: channels) else { refuse("Invalid band color.") }
canvas.setFillColor(color)
canvas.fill(CGRect(x: 0, y: image.height - height, width: width, height: height))
guard let image = canvas.makeImage() else { refuse("Could not rasterize band.") }
let encoded = NSMutableData()
guard let writer = CGImageDestinationCreateWithData(encoded, UTType.png.identifier as CFString, 1, nil) else {
    refuse("Could not create PNG encoder.")
}
CGImageDestinationAddImage(writer, image, nil)
guard CGImageDestinationFinalize(writer) else { refuse("Could not encode PNG.") }
do {
    try (encoded as Data).write(to: output, options: .withoutOverwriting)
} catch {
    refuse("Could not create new PNG: \(error.localizedDescription)")
}
print("\(width) × \(image.height), painted exactly \(height) top rows")
