import Foundation

struct WishCard: Codable, Identifiable {
    var id: String = UUID().uuidString
    var userId: String
    var type: WishCardType
    var title: String
    var content: String = ""
    var recipientContactIds: [String] = []
    var sortOrder: Int = 0
    var createdAt: Date = Date()
    var updatedAt: Date = Date()
}

enum WishCardType: String, Codable, CaseIterable {
    case message = "留言卡"
    case memo = "备忘卡"
    case wish = "心愿卡"
    case matter = "事项卡"
    
    var icon: String {
        switch self {
        case .message: return "📝"
        case .memo: return "📎"
        case .wish: return "💫"
        case .matter: return "📋"
        }
    }
    
    var guidance: String {
        switch self {
        case .message: return "有什么话，想留给在乎的人？"
        case .memo: return "记下重要的账号、网址或信息"
        case .wish: return "有什么心愿，想要被完成？"
        case .matter: return "有什么重要的事，需要交代？"
        }
    }
}
