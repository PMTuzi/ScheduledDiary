import Foundation

struct CheckIn: Codable, Identifiable {
    var id: String = UUID().uuidString
    var userId: String
    var mood: MoodType
    var note: String = ""
    var createdAt: Date = Date()
    
    /// 格式化日期为日历展示用
    var dayString: String {
        let formatter = DateFormatter()
        formatter.dateFormat = "yyyy-MM-dd"
        return formatter.string(from: createdAt)
    }
}

enum MoodType: String, Codable, CaseIterable {
    case happy = "😊"
    case sad = "😢"
    case angry = "😡"
    case love = "🥰"
    case sleepy = "😴"
    case hug = "🤗"
    case frustrated = "😤"
    case celebrate = "🥳"
    case calm = "😌"
    case anxious = "😰"
    
    var label: String {
        switch self {
        case .happy: return "开心"
        case .sad: return "难过"
        case .angry: return "生气"
        case .love: return "被爱"
        case .sleepy: return "困倦"
        case .hug: return "感恩"
        case .frustrated: return "烦躁"
        case .celebrate: return "庆祝"
        case .calm: return "平静"
        case .anxious: return "焦虑"
        }
    }
}
