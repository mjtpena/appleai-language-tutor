import Foundation

struct Language: Identifiable, Hashable {
    let id: String
    let name: String
    let flag: String
    let nativeName: String

    static let all: [Language] = [
        Language(id: "es", name: "Spanish", flag: "🇪🇸", nativeName: "Español"),
        Language(id: "fr", name: "French", flag: "🇫🇷", nativeName: "Français"),
        Language(id: "de", name: "German", flag: "🇩🇪", nativeName: "Deutsch"),
        Language(id: "ja", name: "Japanese", flag: "🇯🇵", nativeName: "日本語"),
        Language(id: "zh", name: "Mandarin", flag: "🇨🇳", nativeName: "普通话"),
        Language(id: "it", name: "Italian", flag: "🇮🇹", nativeName: "Italiano"),
        Language(id: "pt", name: "Portuguese", flag: "🇧🇷", nativeName: "Português"),
        Language(id: "ko", name: "Korean", flag: "🇰🇷", nativeName: "한국어"),
        Language(id: "ar", name: "Arabic", flag: "🇸🇦", nativeName: "العربية"),
        Language(id: "hi", name: "Hindi", flag: "🇮🇳", nativeName: "हिन्दी")
    ]
}
