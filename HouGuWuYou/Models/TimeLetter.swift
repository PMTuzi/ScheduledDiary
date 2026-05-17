import Foundation

struct TimeLetter: Codable, Identifiable {
    var id: String = UUID().uuidString
    var userId: String
    var deliverDate: Date
    var repeatType: RepeatType = .once
    var content: String
    var recipientContactIds: [String] = []
    var isToSelf: Bool = false
    var status: LetterStatus = .pending
    var createdAt: Date = Date()
    
    /// 距离送达还有多少天
    var daysUntilDelivery: Int {
        let calendar = Calendar.current
        let now = calendar.startOfDay(for: Date())
        let target = calendar.startOfDay(for: deliverDate)
        let components = calendar.dateComponents([.day], from: now, to: target)
        return max(components.day ?? 0, 0)
    }
}

enum RepeatType: String, Codable, CaseIterable {
    case once = "仅发一次"
    case yearlyReunion = "每年重逢"
}

enum LetterStatus: String, Codable {
    case pending = "待送达"
    case delivered = "已送达"
    case failed = "送达失败"
}
