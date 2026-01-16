//
//  API.swift
//  ALive
//
//  Created by songxin on 2026/1/15.
//

struct API {
    static let host = "hzm-api.wemant.com"
    
    static func constructUrl(_ path: String) -> String {
        return "https://\(API.host)\(path)"
    }
    
    // 游客登陆
    static let login = constructUrl("/login/guest")
    
    //首页签到列表
    static let home_signList = constructUrl("/sign/status")
    
    //签到
    static let sign = constructUrl("/sign/do")
    
    //累计签到信息
    static let signAllInfo = constructUrl("/history/sign_history_total")
    
    // 获取指定月份签到信息
    static let signInfo_month = constructUrl("/history/sign_history")
    
    // 用户协议：
    static let userH5 = constructUrl("/config/user_policy")
    
    // 隐私协议
    static let privateH5 = constructUrl("/config/privacy_policy")
}
