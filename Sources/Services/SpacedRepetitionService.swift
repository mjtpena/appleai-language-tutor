import Foundation

struct SpacedRepetitionService {
    /// SM-2 algorithm. quality: 0-5 (0=blackout, 5=perfect)
    static func nextReviewInterval(reviewCount: Int, quality: Int) -> TimeInterval {
        let q = max(0, min(5, quality))
        if q < 3 {
            return 60 * 60 // 1 hour
        }
        switch reviewCount {
        case 0:
            return 60 * 60 * 24 // 1 day
        case 1:
            return 60 * 60 * 24 * 6 // 6 days
        default:
            // SM-2 EF formula: EF' = EF + (0.1 - (5-q)*(0.08 + (5-q)*0.02))
            let easinessFactor = max(1.3, 2.5 + 0.1 - 0.08 * Double(5 - q) - 0.02 * Double(5 - q) * Double(5 - q))
            let days = pow(easinessFactor, Double(reviewCount - 1)) * 6.0
            return min(days * 60 * 60 * 24, 60 * 60 * 24 * 180) // cap at 180 days
        }
    }

    static func masteryLevel(from reviewCount: Int, quality: Int) -> Int16 {
        if quality < 3 { return max(0, Int16(reviewCount) - 1) }
        return min(5, Int16(reviewCount))
    }
}
