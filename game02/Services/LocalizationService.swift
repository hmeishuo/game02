import Foundation

struct LocalizationService {
    private let selectedLanguageKey = "selectedLanguage"

    func loadLanguage() -> AppLanguage {
        guard let rawValue = UserDefaults.standard.string(forKey: selectedLanguageKey),
              let language = AppLanguage(rawValue: rawValue) else {
            return .traditionalChinese
        }
        return language
    }

    func saveLanguage(_ language: AppLanguage) {
        UserDefaults.standard.set(language.rawValue, forKey: selectedLanguageKey)
    }

    func localized(_ key: String, language: AppLanguage) -> String {
        guard let path = Bundle.main.path(forResource: language.rawValue, ofType: "lproj"),
              let bundle = Bundle(path: path) else {
            return key
        }

        return NSLocalizedString(key, bundle: bundle, comment: "")
    }
}
