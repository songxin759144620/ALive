//
//  SettingViewController.swift
//  ALive
//
//  Created by songxin on 2026/1/14.
//

import UIKit
import SnapKit

class SettingViewController: BaseVC {
    
    // MARK: - UI组件
    // 头像容器
    private lazy var avatarContainer: UIView = {
        let view = UIView()
        view.backgroundColor = .clear
        return view
    }()
    // 头像
    private lazy var avatarImageView: UIImageView = {
        let iv = UIImageView()
        iv.image = UIImage(named: "illustration-2") // 替换为你的头像图片
        iv.contentMode = .scaleAspectFill
        iv.layer.cornerRadius = 35
        iv.clipsToBounds = true
        return iv
    }()
    // 昵称标签
    private lazy var nicknameLabel: UILabel = {
        let label = UILabel()
        label.text = "昵称昵称昵称"
        label.font = .systemFont(ofSize: 16)
        label.textColor = .darkGray
        return label
    }()
    // 昵称编辑按钮
    private lazy var editNicknameBtn: UIButton = {
        let btn = UIButton(type: .system)
        btn.setImage(UIImage(named: "编辑色块 1"), for: .normal)
        btn.addTarget(self, action: #selector(editNicknameAction), for: .touchUpInside)
        return btn
    }()
    // 功能列表TableView
    private lazy var settingTableView: UITableView = {
        let tv = UITableView(frame: .zero, style: .plain)
        tv.delegate = self
        tv.dataSource = self
        tv.backgroundColor = .clear
        tv.separatorStyle = .none // 隐藏系统分隔线
        tv.register(SettingCell.self, forCellReuseIdentifier: "SettingCell")
        return tv
    }()
    
    private lazy var tableContainView: UIView = {
        let v = UIView()
        v.backgroundColor = .white
        v.layer.maskedCorners = [.layerMinXMinYCorner, .layerMaxXMinYCorner]
        v.layer.cornerRadius = 18
        return v
    }()
    
    // 功能列表数据
    private let settingItems = [
        "成就勋章",
        "设置紧急联系人",
        "签到统计",
        "加入QQ群",
        "用户协议",
        "隐私协议"
    ]
    
    
    // MARK: - 生命周期
    override func viewDidLoad() {
        super.viewDidLoad()
        view.backgroundColor = UIColor(red: 245/255, green: 245/255, blue: 250/255, alpha: 1)
        // 设置导航栏标题
        setNavTitle("设置")
        // 初始化子视图
        setupSubviews()
        setupConstraints()
    }
    
    
    // MARK: - 初始化子视图
    override func setupSubviews() {
        view.addSubview(avatarContainer)
        avatarContainer.addSubview(avatarImageView)
        avatarContainer.addSubview(nicknameLabel)
        avatarContainer.addSubview(editNicknameBtn)
        view.addSubview(tableContainView)
        tableContainView.addSubview(settingTableView)
    }
    
    
    // MARK: - SnapKit约束
    override func setupConstraints() {
        // 头像容器
        avatarContainer.snp.makeConstraints { make in
            make.top.equalTo(customNavBar.snp.bottom).offset(20)
            make.centerX.equalToSuperview()
            make.width.equalToSuperview()
            make.height.equalTo(100)
        }
        // 头像
        avatarImageView.snp.makeConstraints { make in
            make.centerX.equalToSuperview()
            make.top.equalToSuperview()
            make.size.equalTo(70)
        }
        // 昵称
        nicknameLabel.snp.makeConstraints { make in
            make.centerX.equalToSuperview()
            make.top.equalTo(avatarImageView.snp.bottom).offset(8)
        }
        // 编辑按钮
        editNicknameBtn.snp.makeConstraints { make in
            make.left.equalTo(nicknameLabel.snp.right).offset(4)
            make.centerY.equalTo(nicknameLabel)
            make.size.equalTo(16)
        }
        
        tableContainView.snp.makeConstraints { make in
            make.top.equalTo(avatarContainer.snp.bottom).offset(40)
            make.left.right.equalToSuperview()
            make.height.equalTo(settingItems.count * 60 + 30)
        }
        
        // 功能列表
        settingTableView.snp.makeConstraints { make in
            make.top.bottom.equalToSuperview().inset(15)
            make.left.right.equalToSuperview()
        }
    }
    
    
    // MARK: - 事件处理
    @objc private func editNicknameAction() {
        // 编辑昵称的逻辑
        showAlert(message: "点击了编辑昵称")
    }
}


// MARK: - TableView代理
extension SettingViewController: UITableViewDelegate, UITableViewDataSource {
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        settingItems.count
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = tableView.dequeueReusableCell(withIdentifier: "SettingCell", for: indexPath) as! SettingCell
        cell.title = settingItems[indexPath.row]
        return cell
    }
    
    func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
        60
    }
    
    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        tableView.deselectRow(at: indexPath, animated: true)
        switch indexPath.row {
        case 1:
            self.navigationController?.pushViewController(EmergencyContactViewController(), animated: true)
        case 3:
            // 弹出成功弹窗
            let qqvc = QQGroupSheetVC()
            qqvc.modalPresentationStyle = .overFullScreen
            present(qqvc, animated: false)
        case 4:
            let agreementh5 = WebViewController()
            agreementh5.targetURL = URL(string: API.userH5)
            self.navigationController?.pushViewController(agreementh5, animated: true)
        case 5:
            let agreementh5 = WebViewController()
            agreementh5.targetURL = URL(string: API.privateH5)
            self.navigationController?.pushViewController(agreementh5, animated: true)
        default:
            break
        }
    }
}


// MARK: - 自定义SettingCell
class SettingCell: UITableViewCell {
    // 标题
    var title: String? {
        didSet {
            titleLabel.text = title
        }
    }
    
    // 标题Label
    private lazy var titleLabel: UILabel = {
        let label = UILabel()
        label.font = .systemFont(ofSize: 15)
        label.textColor = UIColor(rgbHex: 0x5D4798)
        return label
    }()
    // 箭头图标
    private lazy var arrowIcon: UIImageView = {
        let iv = UIImageView(image: UIImage(named: "Vector 4"))
        return iv
    }()
    
    override init(style: UITableViewCell.CellStyle, reuseIdentifier: String?) {
        super.init(style: style, reuseIdentifier: reuseIdentifier)
        setupUI()
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    private func setupUI() {
        backgroundColor = .white
        // 避免cell点击时背景变色
        selectionStyle = .none
        
        contentView.addSubview(titleLabel)
        contentView.addSubview(arrowIcon)
        
        // 约束
        titleLabel.snp.makeConstraints { make in
            make.left.equalToSuperview().offset(25)
            make.centerY.equalToSuperview()
        }
        arrowIcon.snp.makeConstraints { make in
            make.right.equalToSuperview().offset(-25)
            make.centerY.equalToSuperview()
        }
    }
}
