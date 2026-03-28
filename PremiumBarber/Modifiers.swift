import SwiftUI

extension Image {
    func resizedImage(width: CGFloat, height: CGFloat) -> some View {
        self
            .resizable()
            .scaledToFit()
            .frame(width: width, height: height)
    }
}
