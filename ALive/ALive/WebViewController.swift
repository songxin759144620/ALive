//
//  WebViewController.swift
//  ALive
//
//  Created by songxin on 2026/1/14.
//

import UIKit
import WebKit
import SnapKit

// 继承自你的 BaseVC（已包含导航栏头部）
class WebViewController: BaseVC {
    
    // MARK: - 核心属性
    /// 要加载的网页URL
    var targetURL: URL?
    /// 网页标题（可选，优先使用网页自身标题）
    var pageTitle: String?
    
    // MARK: - UI组件
    /// WebView 核心视图
    private lazy var webView: WKWebView = {
        let config = WKWebViewConfiguration()
        // 开启JS交互（根据需求调整）
        config.preferences.javaScriptEnabled = true
        config.preferences.javaScriptCanOpenWindowsAutomatically = false
        
        let webView = WKWebView(frame: .zero, configuration: config)
        webView.navigationDelegate = self
        webView.uiDelegate = self
        // 允许上下拉回弹
        webView.scrollView.bounces = true
        // 禁用缩放（根据需求调整）
        webView.scrollView.maximumZoomScale = 1.0
        webView.scrollView.minimumZoomScale = 1.0
        return webView
    }()
    
    /// 网页加载进度条
    private lazy var progressView: UIProgressView = {
        let progressView = UIProgressView(progressViewStyle: .bar)
        progressView.tintColor = .systemBlue // 进度条颜色
        progressView.trackTintColor = .lightGray // 轨道颜色
        return progressView
    }()
    
    // MARK: - 生命周期
    override func viewDidLoad() {
        super.viewDidLoad()
        // 初始化UI
        setupUI()
        // 设置约束
        setupConstraints()
        // 加载网页
        loadWebPage()
        // 监听进度条
        addProgressObserver()
    }
    
    // MARK: - 初始化UI
    private func setupUI() {
        view.backgroundColor = .white
        
        // 设置导航栏标题（优先用传入的标题，否则后续用网页标题）
        if let pageTitle = pageTitle {
            self.navigationItem.title = pageTitle
        }
        
        // 添加子视图
        view.addSubview(webView)
        view.addSubview(progressView)
    }
    
    // MARK: - SnapKit 约束
    override func setupConstraints() {
        // 进度条约束（贴导航栏底部，左右全屏）
        progressView.snp.makeConstraints { make in
            make.top.equalTo(view.snp.top).offset(kNaviBarHeight + kStatuBarHeight)
            make.left.right.equalToSuperview()
            make.height.equalTo(2)
        }
        
        // WebView 约束（从进度条底部到屏幕底部，适配SafeArea）
        webView.snp.makeConstraints { make in
            make.top.equalTo(progressView.snp.bottom)
            make.left.right.equalToSuperview()
            make.bottom.equalTo(view.safeAreaLayoutGuide.snp.bottom)
        }
    }
    
    // MARK: - 加载网页
    private func loadWebPage() {
        guard let url = targetURL else {
            // 加载失败提示
            showLoadFailedHint()
            return
        }
        
        let request = URLRequest(url: url)
        webView.load(request)
    }
    
    // MARK: - 监听加载进度
    private func addProgressObserver() {
        webView.addObserver(self, forKeyPath: "estimatedProgress", options: .new, context: nil)
    }
    
    override func observeValue(forKeyPath keyPath: String?, of object: Any?, change: [NSKeyValueChangeKey : Any]?, context: UnsafeMutableRawPointer?) {
        if keyPath == "estimatedProgress" {
            // 更新进度条
            progressView.progress = Float(webView.estimatedProgress)
            // 加载完成后隐藏进度条
            if webView.estimatedProgress >= 1.0 {
                UIView.animate(withDuration: 0.3) {
                    self.progressView.alpha = 0
                }
            }
        }
    }
    
    // MARK: - 辅助方法：加载失败提示
    private func showLoadFailedHint() {
        let hintLabel = UILabel()
        hintLabel.text = "网页地址无效或加载失败"
        hintLabel.textColor = .darkGray
        hintLabel.textAlignment = .center
        hintLabel.font = .systemFont(ofSize: 16)
        view.addSubview(hintLabel)
        
        hintLabel.snp.makeConstraints { make in
            make.center.equalToSuperview()
            make.left.right.equalToSuperview().inset(20)
        }
    }
}

// MARK: - WKNavigationDelegate 实现（网页导航回调）
extension WebViewController: WKNavigationDelegate {
    // 网页开始加载
    func webView(_ webView: WKWebView, didStartProvisionalNavigation navigation: WKNavigation!) {
        progressView.alpha = 1.0 // 显示进度条
    }
    
    // 网页加载完成
    func webView(_ webView: WKWebView, didFinish navigation: WKNavigation!) {
        // 如果未传入标题，使用网页自身标题
        if pageTitle == nil {
            navigationItem.title = webView.title
        }
    }
    
    // 网页加载失败
    func webView(_ webView: WKWebView, didFail navigation: WKNavigation!, withError error: Error) {
        showLoadFailedHint()
        progressView.alpha = 0 // 隐藏进度条
    }
}

// MARK: - WKUIDelegate 实现（处理网页弹窗等UI交互）
extension WebViewController: WKUIDelegate {
    // 处理网页的alert弹窗
    func webView(_ webView: WKWebView, runJavaScriptAlertPanelWithMessage message: String, initiatedByFrame frame: WKFrameInfo, completionHandler: @escaping () -> Void) {
        let alert = UIAlertController(title: "提示", message: message, preferredStyle: .alert)
        alert.addAction(UIAlertAction(title: "确定", style: .default, handler: { _ in
            completionHandler()
        }))
        present(alert, animated: true)
    }
}
