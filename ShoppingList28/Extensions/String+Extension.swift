import Foundation

extension String {
    func validatedAsDecimalInput() -> String {
        var result = ""
        var separatorUsed = false
        
        for (index, char) in self.enumerated() {
            if char.isWholeNumber {
                result.append(char)
            } else if char == "." || char == ",",
                      !separatorUsed,
                      index != 0 {
                result.append(char)
                separatorUsed = true
            }
        }
        
        return result
    }
}
