import Foundation

struct User: Codable, Identifiable {
    var id: String = UUID().uuidString
    var phoneNumber: String?
    var email: String?
    var nickname: String = ""
    var avatarURL: String?
    var loginMethods: [LoginMethod] = [.phone]
    
    // 打卡设置
    var checkInCycle: CheckInCycle = .daily
    
    // 守护模式
    var guardianModeEnabled: Bool = false
    var guardianPreAuthorized: Bool = false
    
    // 虚拟植物（合入User）
    var plantType: PlantType = .succulent
    var plantStage: PlantStage = .seed
    var consecutiveDays: Int = 0
    var totalWateringDays: Int = 0
    var plantRedeemed: Bool = false
    
    // 心情洞察缓存
    var lastMoodReportMonth: String?
    var moodDistributionCache: [String: Int]? // emoji -> count
    
    var createdAt: Date = Date()
    var updatedAt: Date = Date()
}

enum LoginMethod: String, Codable, CaseIterable {
    case phone
    case wechat
    case appleId
}

enum CheckInCycle: String, Codable, CaseIterable {
    case daily = "每天"
    case triweekly = "每3天"
    case weekly = "每周"
    
    var days: Int {
        switch self {
        case .daily: return 1
        case .triweekly: return 3
        case .weekly: return 7
        }
    }
    
    /// 超过几个周期触发守护（2个周期）
    var triggerAfterCycles: Int { 2 }
    
    /// 触发守护前的天数阈值
    var triggerDays: Int { days * triggerAfterCycles }
}

enum PlantType: String, Codable, CaseIterable {
    case succulent = "多肉"
    case sunflower = "向日葵"
    case mint = "薄荷"
    case lavender = "薰衣草"
    case rose = "玫瑰"
}

enum PlantStage: String, Codable, CaseIterable {
    case seed = "种子"
    case sprout = "发芽"
    case leaf = "长叶"
    case bloom = "开花"
    
    var emoji: String {
        switch self {
        case .seed: return "🟤"
        case .sprout: return "🌱"
        case .leaf: return "🌿"
        case .bloom: return "🌸"
        }
    }
    
    /// 根据连续打卡天数判断阶段
    static func from(days: Int) -> PlantStage {
        switch days {
        case 0: return .seed
        case 1...24: return .sprout
        case 25...65: return .leaf
        default: return .bloom
        }
    }
}
