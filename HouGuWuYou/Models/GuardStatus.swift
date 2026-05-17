import Foundation

struct GuardStatus: Codable, Identifiable {
    var id: String = UUID().uuidString
    var userId: String
    var currentStage: SignalStage = .normal
    var lastCheckInTime: Date?
    var stageTriggerTimes: [SignalStage: Date] = [:]
    var updatedAt: Date = Date()
    
    /// 信号强度描述（0-4格）
    var signalStrength: Int {
        switch currentStage {
        case .normal: return 4
        case .signalWeak: return 3
        case .pushNotified: return 2
        case .smsNotified: return 1
        case .phoneCalled, .waitingPeriod, .wishLit: return 0
        }
    }
    
    /// 信号格视图描述
    var signalDescription: String {
        switch currentStage {
        case .normal: return "信号满格"
        case .signalWeak: return "信号减弱"
        case .pushNotified: return "正在联系你"
        case .smsNotified: return "短信已发送"
        case .phoneCalled: return "电话已拨打"
        case .waitingPeriod: return "等待确认中"
        case .wishLit: return "心愿信已点亮"
        }
    }
}

enum SignalStage: String, Codable, CaseIterable {
    case normal = "正常"
    case signalWeak = "信号减弱"
    case pushNotified = "推送中"
    case smsNotified = "短信中"
    case phoneCalled = "电话中"
    case waitingPeriod = "等待期"
    case wishLit = "已点亮"
}
