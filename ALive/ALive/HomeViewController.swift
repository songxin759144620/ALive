//
//  Untitled.swift
//  ALive
//
//  Created by songxin on 2026/1/14.
//

import UIKit
import SnapKit
import SVProgressHUD

class HomeViewController: UIViewController {

    // MARK: - 顶部区域（头像+问候+设置）
    private let topView = UIView()
    private let avatarBG = UIImageView()
    private let avatarImageView = UIImageView()
    private let nameLabel = UILabel()
    private let greetingLabel = UILabel()
    private let settingButton = UIButton(type: .system)
    
    // MARK: - 中间区域（天数圆环+日期选择器）
    private let middleView = UIView()
    private let middleBg = UIImageView()
    private let dayLabel = UILabel()
    private let daysTextLabel = UILabel()
    private let dateCollectionView: UICollectionView = {
        let layout = UICollectionViewFlowLayout()
        layout.scrollDirection = .horizontal
        layout.minimumInteritemSpacing = 8
        let cv = UICollectionView(frame: .zero, collectionViewLayout: layout)
        cv.showsHorizontalScrollIndicator = false
        return cv
    }()
    
    // MARK: - 底部区域（签到按钮+提示+成就）
    private let bottomView = UIView()
    private let checkInButton = UIButton(type: .system)
    private let tipLabel = UILabel()
    
    lazy var protocolLabel: YYLabel = {
        let label = YYLabel()
        label.backgroundColor = UIColor.clear
        label.font = UIFont.systemFont(ofSize: 12)
        label.numberOfLines = 2
        label.lineBreakMode = .byCharWrapping
        label.translatesAutoresizingMaskIntoConstraints = false
        label.preferredMaxLayoutWidth = kScreenWidth - 40
        self.view.addSubview(label)
        label.snp.makeConstraints { make in
            make.bottom.equalToSuperview().inset(40)
            make.width.lessThanOrEqualTo(kScreenWidth - 40)
            make.centerX.equalToSuperview()
        }
        return label

    }()
    
    override func viewDidLoad() {
        super.viewDidLoad()
        view.backgroundColor = UIColor(rgbString: "0xDFE2EC")
        self.navigationController?.setNavigationBarHidden(true, animated: false)
        setupSubviews()
        setupConstraints()
        setupStyles()
        
        touristLogin()
    }


    // MARK: - 初始化子视图
    private func setupSubviews() {
        // 顶部区域
        view.addSubview(topView)
        topView.addSubview(avatarBG)
        avatarBG.addSubview(avatarImageView)
        topView.addSubview(nameLabel)
        topView.addSubview(greetingLabel)
        topView.addSubview(settingButton)
        
        // 中间区域
        view.addSubview(middleView)
        middleView.addSubview(middleBg)
        middleView.addSubview(dayLabel)
        middleView.addSubview(daysTextLabel)
        
        view.addSubview(dateCollectionView)
        
        // 底部区域
        view.addSubview(bottomView)
        bottomView.addSubview(checkInButton)
        bottomView.addSubview(tipLabel)
    }


    // MARK: - SnapKit约束（上、中、下三部分）
    private func setupConstraints() {
        // 顶部区域约束
        topView.snp.makeConstraints { make in
            make.top.equalTo(view.safeAreaLayoutGuide.snp.top)
            make.left.right.equalToSuperview().inset(20)
            make.height.equalTo(60)
        }
        avatarBG.snp.makeConstraints { make in
            make.centerY.equalToSuperview()
            make.left.equalToSuperview()
            make.size.equalTo(40)
        }
        avatarImageView.snp.makeConstraints { make in
            make.center.equalToSuperview()
            make.size.equalTo(70)
        }
        nameLabel.snp.makeConstraints { make in
            make.top.equalTo(3)
            make.left.equalTo(avatarImageView.snp.right).offset(10)
        }
        greetingLabel.snp.makeConstraints { make in
            make.top.equalTo(nameLabel.snp.bottom).offset(2)
            make.left.equalTo(avatarImageView.snp.right).offset(10)
        }
        settingButton.snp.makeConstraints { make in
            make.centerY.equalToSuperview()
            make.right.equalToSuperview()
            make.size.equalTo(24)
        }


        // 中间区域约束
        middleView.snp.makeConstraints { make in
            make.top.equalTo(topView.snp.bottom).offset(20)
            make.left.right.equalToSuperview()
            make.height.equalTo(300) // 中间区域高度
        }
        middleBg.snp.makeConstraints { make in
            make.centerX.equalToSuperview()
            make.top.equalToSuperview()
        }
        dayLabel.snp.makeConstraints { make in
            make.centerX.equalToSuperview()
            make.top.equalTo(120)
        }
        daysTextLabel.snp.makeConstraints { make in
            make.centerX.equalToSuperview()
            make.top.equalTo(dayLabel.snp.bottom).offset(15)
        }
        
        dateCollectionView.snp.makeConstraints { make in
            make.left.right.equalToSuperview().inset(15)
            make.top.equalTo(middleView.snp.bottom).offset(30)
        }
        
        // 底部区域约束
        bottomView.snp.makeConstraints { make in
            make.top.equalTo(middleView.snp.bottom).offset(20)
            make.left.right.equalToSuperview()
            make.bottom.equalTo(view.safeAreaLayoutGuide.snp.bottom)
        }
        checkInButton.snp.makeConstraints { make in
            make.top.left.right.equalToSuperview().inset(20)
            make.height.equalTo(50)
        }
        tipLabel.snp.makeConstraints { make in
            make.top.equalTo(checkInButton.snp.bottom).offset(10)
            make.centerX.equalToSuperview()
        }
    }


    // MARK: - 样式配置（颜色、字体等）
    private func setupStyles() {
        // 顶部
        avatarBG.image = UIImage(named: "Avatar")
        avatarImageView.image = UIImage(named: "illustration-2")
        nameLabel.text = "Hi 昵称"
        nameLabel.textColor = UIColor(rgbHex: 0x9E6DFB)
        nameLabel.font = .systemFont(ofSize: 14)
        greetingLabel.text = "开启新的一天"
        greetingLabel.font = .systemFont(ofSize: 14)
        settingButton.setImage(UIImage(named: "filter"), for: .normal)
        settingButton.tintColor = .darkGray
        settingButton.addTarget(self, action: #selector(settingAction), for: .touchUpInside)
        
        // 中间
        middleBg.image = UIImage(named: "deco")
        dayLabel.text = "198"
        dayLabel.font = .boldSystemFont(ofSize: 40)
        daysTextLabel.text = "DAYS"
        daysTextLabel.font = .systemFont(ofSize: 14)
        daysTextLabel.textColor = .gray
        
        // 底部
        checkInButton.setTitle("点击，证明你还活着", for: .normal)
        checkInButton.backgroundColor = UIColor(red: 130/255, green: 90/255, blue: 255/255, alpha: 1)
        checkInButton.setTitleColor(.white, for: .normal)
        checkInButton.layer.cornerRadius = 25
        tipLabel.text = "2日未确认，系统将在次日短信提醒你的紧急联系人"
        tipLabel.font = .systemFont(ofSize: 12)
        tipLabel.textColor = UIColor(rgbHex: 0x5D4798)
        
        let str = "点击即同意《隐私政策》和《用户协议》"
        let attrString = NSMutableAttributedString(string: str, attributes: [NSAttributedString.Key.foregroundColor: UIColor.white, .font: UIFont.systemFont(ofSize: 12)])

        let range = (attrString.string as NSString).range(of: "《用户协议》")
        if range.location != NSNotFound {
            attrString.yy_setTextHighlight(range, color: UIColor(rgbHex: 0x8A70F8), backgroundColor: .clear) { [weak self] _, _, _, _ in
                let agreementh5 = WebViewController()
                agreementh5.targetURL = URL(string: API.userH5)
                self?.navigationController?.pushViewController(agreementh5, animated: true)
            }
        }
        let range2 = (attrString.string as NSString).range(of: "《隐私政策》")
        if range2.location != NSNotFound {
            attrString.yy_setTextHighlight(range2, color: UIColor(rgbHex: 0x8A70F8), backgroundColor: .clear) { [weak self] _, _, _, _ in
                let privacyh5 = WebViewController()
                privacyh5.targetURL = URL(string: API.privateH5)
                self?.navigationController?.pushViewController(privacyh5, animated: true)
            }
        }

        let nsrangeAll = NSRange(location: 0, length: (attrString.string as NSString).length)
        let style = NSMutableParagraphStyle()
        style.lineSpacing = 3
        attrString.addAttribute(.paragraphStyle, value: style, range: nsrangeAll)

        protocolLabel.attributedText = attrString
    }
    
    @objc func settingAction() {
        self.navigationController?.pushViewController(SettingViewController(), animated: true)
    }
}

extension HomeViewController {
    private func touristLogin() {
        UserManager.shared.touristLogin()
    }
}


// MARK: - 日期选择器的CollectionView代理（示例）
extension HomeViewController: UICollectionViewDataSource, UICollectionViewDelegateFlowLayout {
    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
        return 8 // 示例显示8个日期
    }
    
    func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        let cell = collectionView.dequeueReusableCell(withReuseIdentifier: "DateCell", for: indexPath)
        // 这里需要自定义Cell，设置日期和“Tue”标签
        return cell
    }
    
    func collectionView(_ collectionView: UICollectionView, layout collectionViewLayout: UICollectionViewLayout, sizeForItemAt indexPath: IndexPath) -> CGSize {
        return CGSize(width: 30, height: 40)
    }
}
