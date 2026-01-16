//
//  ALGradientButton.swift
//  ALive
//
//  Created by songxin on 2026/1/15.
//
import UIKit

class ALGradientButton: UIButton {
    /// 渐变图层各属性，有默认值
    var colors: [Any] {
        get {
            return gradientLayer.colors ?? []
        }
        set {
            gradientLayer.colors = newValue
        }
    }

    var locations: [NSNumber] {
        get {
            return gradientLayer.locations ?? []
        }
        set {
            gradientLayer.locations = newValue
        }
    }

    var startPoint: CGPoint {
        get {
            return gradientLayer.startPoint
        }
        set {
            gradientLayer.startPoint = newValue
        }
    }

    var endPoint: CGPoint {
        get {
            return gradientLayer.endPoint
        }
        set {
            gradientLayer.endPoint = newValue
        }
    }

    var gradientLayer: CAGradientLayer {
        return layer as! CAGradientLayer
    }

    override class var layerClass: AnyClass {
        return CAGradientLayer.self
    }

    @available(*, unavailable)
    required init?(coder _: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }

    override init(frame: CGRect) {
        super.init(frame: frame)
        setTitleColor(.white, for: .normal)
        contentMode = .scaleAspectFit
        layer.cornerRadius = 29
        layer.masksToBounds = true
        titleLabel?.font = UIFont.systemFont(ofSize: 20)
        startPoint = CGPoint(x: 0.0, y: 0.0)
        endPoint = CGPoint(x: 0.0, y: 1.0)
        colors = [UIColor(rgbHex: 0xBF7BFB).cgColor,
                  UIColor(rgbHex: 0x58378E).cgColor]
    }
}
