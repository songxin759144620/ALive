//
//  UserManager.swift
//  ALive
//
//  Created by songxin on 2026/1/15.
//

import SmartCodable
import SVProgressHUD

class UserManager {
    static let shared = UserManager()
    var model: UserModel?
    
    init() {}
    
    func touristLogin() {
        SVProgressHUD.show()
        Network<UserModel>.post(url: API.login, param: ["imei": getImei()]) { result in
            switch result {
            case .success(let success):
                print(success)
            case .failure(let error):
                print(error.localizedDescription)
            }
         }
     }
    
    private func getImei() -> String {
        if let imei = try? KeychainManager.shared.readString(for: "IMEI") {
            return imei
        } else {
            let value = UIDevice.current.identifierForVendor?.uuidString ?? ""
            try? KeychainManager.shared.save(value, for: "IMEI")
            return value
        }
    }
}

// "token": "eyJ0eXAiOiJKV1QiLCJhbGciOiJIUzI1NiJ9.eyJpc3MiOiJhcGkuaHVvemhlbWUuY29tIiwiYXVkIjoiZ3Vlc3RfdXNlciIsImlhdCI6MTc2ODM4OTM0MSwiZXhwIjoxNzY4OTk0MTQxLCJ1dWlkIjoiYTJjN2RjYmEtZjIxYy00MzkxLWIzZjUtYTFjZmY2OWJkZmQ5IiwiZGV2aWNlaWQiOiIxMjMxMjMxMzEyMzEifQ.iQGbQnsMeyd9GIaJIo5lWBlRVLkkJNqZufeIMNi8XiU", //登录token
// "uuid": "a2c7dcba-f21c-4391-b3f5-a1cff69bdfd9", //登录UUID
// "user_info": {
// "id": "1",
// "deviceid": "123123131231", //设备号
// "uuid": "a2c7dcba-f21c-4391-b3f5-a1cff69bdfd9", //UUID
// "nickname": "游客a2c7dcba", //昵称
// "avatar": "", //头像
// "login_time": 1768389341, //登录时间
// "register_time": "1768389152" //注册时间
// } //用户信息
struct UserModel: SmartCodable {
    var token: String?
    var uuid: String?
    var user_info: UserInfo?
    
    struct UserInfo: SmartCodable {
        var id: String?
        var deviceid: String?
        var uuid: String?
        var nickname: String?
        var avatar: String?
        var login_time: TimeInterval?
        var register_time: TimeInterval?
    }
}
