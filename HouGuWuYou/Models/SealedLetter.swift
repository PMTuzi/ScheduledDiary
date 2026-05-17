import Foundation

/// 封存信 - 替代时光胶囊的单向信件
/// 用户自己写一封信，设定开放日期，到期自动发送给守护联系人
struct SealedLetter: Codable, Identifiable {
    var id: String = UUID().uuidString
    var userId: String
    var title: String
    var content: String
    var openDate: Date
    var recipientContactIds: [String] = []
    var status: SealedLetterStatus = .sealed
    var createdAt: Date = Date()
    
    /// 距离开放还有多少天
    var daysUntilOpen: Int {
        let calendar = Calendar.current
        let now = calendar.startOfDay(for: Date())
        let target = calendar.startOfDay(for: openDate)
        let components = calendar.dateComponents([.day], from: now, to: target)
        return max(components.day ?? 0, 0)
    }
    
    /// 是否已到开放日
    var isOpenable: Bool {
        Date() >= openDate
    }
}

enum SealedLetterStatus: String, Codable {
    case sealed = "封存中"
    case opened = "已开启"
    case delivered = "已送达"
}
