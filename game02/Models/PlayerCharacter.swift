import Foundation

enum PlayerCharacter: String, CaseIterable {
    case cat
    case dog

    var displayName: String {
        switch self {
        case .cat:
            return "Cat"
        case .dog:
            return "Dog"
        }
    }

    var icon: String {
        switch self {
        case .cat:
            return "cat"
        case .dog:
            return "dog"
        }
    }
}
