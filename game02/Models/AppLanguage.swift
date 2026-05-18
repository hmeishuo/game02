import Foundation

enum AppLanguage: String, CaseIterable {
    case english = "en"
    case traditionalChinese = "zh-Hant"

    var displayName: String {
        switch self {
        case .english:
            return "English"
        case .traditionalChinese:
            return "繁體中文"
        }
    }

    var hudCode: String {
        switch self {
        case .english:
            return "EN"
        case .traditionalChinese:
            return "中"
        }
    }
}
