// Finner ansiktet i hvert bilde i en mappe (Apple Vision), til beskjæring som følger personen som går med kameraet.
//   swift ansikt.swift <mappe med f_00001.jpg ...>   ->  én linje per bilde: filnavn x_midt y_midt bredde (0..1, y fra toppen)
// Bilder uten ansikt gir «filnavn -». Største ansikt vinner.
import Foundation
import Vision
import AppKit

let mappe = CommandLine.arguments[1]
let filer = try FileManager.default.contentsOfDirectory(atPath: mappe).filter { $0.hasSuffix(".jpg") }.sorted()
for f in filer {
    guard let bilde = NSImage(contentsOfFile: mappe + "/" + f)?.cgImage(forProposedRect: nil, context: nil, hints: nil) else { continue }
    let req = VNDetectFaceRectanglesRequest()
    try? VNImageRequestHandler(cgImage: bilde).perform([req])
    if let a = req.results?.max(by: { $0.boundingBox.width < $1.boundingBox.width }) {
        let b = a.boundingBox
        print(f, String(format: "%.4f %.4f %.4f", b.midX, 1 - b.midY, b.width))
    } else {
        print(f, "-")
    }
}
