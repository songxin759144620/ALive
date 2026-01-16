//
//  Network.swift
//  ALive
//
//  Created by songxin on 2026/1/15.
//
import Alamofire
import SmartCodable

struct Network<T: SmartCodable> {
    static func post(url: String, param: [String: Any]? = nil, completion: @escaping (Result<T, Error>) -> Void) {
        // 设置公共请求头
        let requestHeaders: HTTPHeaders = [
            "Accept": "application/json",
            "Content-Type": "application/json"
        ]

        AF.request(url, method: .post, parameters: param,
                   encoding: JSONEncoding.default,
                   headers: requestHeaders)
            .responseJSON { resp in
                switch resp.result {
                case .success(let model):
                    // 成功
                    if let dic = model as? [String: Any],
                       let code = dic["code"] as? Int,
                       code == 200,
                       let itemDic = dic["data"] as? [String: Any],
                       let item = T.deserialize(from: itemDic)
                    {
                        completion(.success(item))
                    }else{
                        let error = NSError(domain: "com.yourapp.error",
                                            code: 1001,
                                            userInfo: [NSLocalizedDescriptionKey: "数据异常"])
                        completion(.failure(error))
                    }
                case .failure(let err):
                    completion(.failure(err))
                }
            }
    }
}
