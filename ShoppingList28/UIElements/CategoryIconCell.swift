import SwiftUI

/// Displays a circular category icon with optional selection highlight.
///
/// Accepts:
/// - `imageName`: image name from assets
/// - `isSelected`: whether the icon is shown in an active (highlighted) state.
///   Use `true` both for selection mode and when displaying in the list.
/// - `selectionColor`: color used for the background when the icon is selected.
///   Defaults to `.slAdditionalBlue` if not specified.
struct CategoryIconCell: View {
    let imageName: String
    let isSelected: Bool
    let selectionColor: Color?
    
    init(
        imageName: String = "airplane",
        isSelected: Bool = false,
        selectionColor: Color? = nil
    ) {
        self.imageName = imageName
        self.isSelected = isSelected
        self.selectionColor = selectionColor
    }
    
    var body: some View {
        Image(imageName)
            .resizable()
            .scaledToFit()
            .foregroundStyle(isSelected ? .slIconForegroundCategorySelected : .slTextForegroundMain)
            .padding(12)
            .background(
                Circle()
                    .fill(isSelected ? (selectionColor ?? .slAdditionalBlue) : .slIconBackground))
    }
}

#Preview("Category Icon Light") {
    VStack {
        CategoryIconCell()
            .frame(width: 56, height: 56)
        
        CategoryIconCell(isSelected: true)
            .frame(width: 56, height: 56)
    }
}

#Preview("Category Icon Dark") {
    VStack {
        CategoryIconCell()
            .frame(width: 56, height: 56)
        
        CategoryIconCell(isSelected: true)
            .frame(width: 56, height: 56)
    }
    .preferredColorScheme(.dark)
}
