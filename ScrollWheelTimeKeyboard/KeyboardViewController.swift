//
//  KeyboardViewController.swift
//  ScrollWheelTimeKeyboard
//

import UIKit

class KeyboardViewController: UIInputViewController {

    @IBOutlet var nextKeyboardButton: UIButton!
    @IBOutlet var backspaceButton: UIButton!
    @IBOutlet var backspaceX4Button: UIButton!
    @IBOutlet var datePicker: UIDatePicker!
    @IBOutlet var inputButton: UIButton!
    @IBOutlet var settingsButton: UIButton!
    @IBOutlet var hideKeyboardButton: UIButton!
    var datePickerString: String!
    
    @IBOutlet var settingsView: UIView!
    @IBOutlet var info24HourTimeLabel: UILabel!
    @IBOutlet var set12HourTimeButton: UIButton!
    @IBOutlet var set24HourTimeButton: UIButton!
    
    //输入按钮按下触发的输入函数
    @objc func inputFunc(){
        let textDocumentProxy = self.textDocumentProxy
        let userDefaults = UserDefaults.standard
        let dateFromatter = DateFormatter()
        dateFromatter.dateFormat = "HHmm"
        datePickerString = dateFromatter.string(from: datePicker.date)
        if userDefaults.bool(forKey: "is24-HourTime") == true {
            textDocumentProxy.insertText(datePickerString)
        }else{
            dateFromatter.dateFormat = "hhmm"
            datePickerString = dateFromatter.string(from: datePicker.date)
            let datePickerStringInt = Int(datePickerString)
            if datePickerStringInt! >= 1300 {
                datePickerString = "\(datePickerStringInt! - 1200)"
            }
            if datePickerStringInt! <= 100 {
                datePickerString = "\(datePickerStringInt! + 1200)"
            }
            textDocumentProxy.insertText(datePickerString)
        }
    }
    
    @objc func backspaceFunc(){
        let textDocumentProxy = self.textDocumentProxy
        textDocumentProxy.deleteBackward()
    }
    
    @objc func backspaceX4Func(){
        let textDocumentProxy = self.textDocumentProxy
        for _ in 1...4 {
            textDocumentProxy.deleteBackward()
        }
    }
    
    @objc func hideKeyboardFunc(){
        dismissKeyboard()
    }
    
    @objc func showSettingsView(){
        let userDefaults = UserDefaults.standard
        let textDocumentProxy = self.textDocumentProxy
        //设置视图
        self.settingsView = UIView()
        //self.settingsView.backgroundColor = UIColor.white
        if textDocumentProxy.keyboardAppearance == UIKeyboardAppearance.dark {
            self.settingsView.backgroundColor = UIColor.init(red: 0.18, green: 0.18, blue: 0.18, alpha: 1.0)
        } else {
            self.settingsView.backgroundColor = UIColor.init(red: 0.84, green: 0.84, blue: 0.84, alpha: 1.0)
        }
        self.view.addSubview(settingsView)
        self.settingsView.snp.makeConstraints{(make) in
            //make.height.equalTo(40)
            //make.width.equalTo(40)
            make.left.right.equalToSuperview().offset(0)
            make.bottom.top.equalToSuperview().offset(0)
        }
        //询问使用12/24小时制的文字标签
        self.info24HourTimeLabel = UILabel()
        self.info24HourTimeLabel.text = NSLocalizedString("Are you using the 24-hour or 12-hour time?", comment: "Are you using the 12-hour or 24-hour time?")
        self.settingsView.addSubview(info24HourTimeLabel)
        self.info24HourTimeLabel.snp.makeConstraints{(make) in
            make.height.equalTo(30)
            //make.width.equalTo(200)
            //make.left.equalToSuperview().offset(80)
            //make.right.equalToSuperview().offset(-80)
            //make.bottom.equalToSuperview().offset(-120)
            make.top.equalToSuperview().offset(60)
            make.centerX.equalToSuperview()
        }
        //设置12小时按钮
        self.set12HourTimeButton = UIButton(type: UIButton.ButtonType.system)
        self.set12HourTimeButton.addTarget(self, action: #selector(self.set12or24HourTime), for: UIControl.Event.touchUpInside)
        self.settingsView.addSubview(set12HourTimeButton)
        self.set12HourTimeButton.setTitleColor(UIColor.black, for: UIControl.State())
        if userDefaults.bool(forKey: "is24-HourTime") == false && userDefaults.bool(forKey: "is24-HourTimeSet") == true {
            self.set12HourTimeButton.backgroundColor = UIColor.systemBlue
        }else{
            self.set12HourTimeButton.backgroundColor = UIColor.white
        }
        self.set12HourTimeButton.layer.cornerRadius = 6.0
        self.set12HourTimeButton.setTitle(NSLocalizedString("12-Hour Time", comment: "12-Hour Time"), for: UIControl.State())
        self.set12HourTimeButton.snp.makeConstraints{(make) in
            make.height.equalTo(40)
            make.width.equalTo(120)
            make.left.equalToSuperview().offset(35)
            make.bottom.equalToSuperview().offset(-20)
        }
        //设置24小时按钮
        self.set24HourTimeButton = UIButton(type: UIButton.ButtonType.system)
        self.set24HourTimeButton.addTarget(self, action: #selector(self.set12or24HourTime), for: UIControl.Event.touchUpInside)
        self.settingsView.addSubview(set24HourTimeButton)
        self.set24HourTimeButton.setTitleColor(UIColor.black, for: UIControl.State())
        if userDefaults.bool(forKey: "is24-HourTime") == true && userDefaults.bool(forKey: "is24-HourTimeSet") == true {
            self.set24HourTimeButton.backgroundColor = UIColor.systemBlue
        }else{
            self.set24HourTimeButton.backgroundColor = UIColor.white
        }
        self.set24HourTimeButton.layer.cornerRadius = 6.0
        self.set24HourTimeButton.setTitle(NSLocalizedString("24-Hour Time", comment: "24-Hour Time"), for: UIControl.State())
        self.set24HourTimeButton.snp.makeConstraints{(make) in
            make.height.equalTo(40)
            make.width.equalTo(120)
            make.right.equalToSuperview().offset(-35)
            make.bottom.equalToSuperview().offset(-20)
        }
        //重新加载datePicker以避免更改时区后不显示对应样式
        self.datePicker.isHidden = true
        self.datePicker.isHidden = false
        
        self.settingsView.isHidden = false
    }
    
    @objc func set12or24HourTime(sender: AnyObject){
        let userDefaults = UserDefaults.standard
        let selectedButton = sender as! UIButton
        if selectedButton == self.set12HourTimeButton {
            userDefaults.setValue(true, forKey: "is24-HourTimeSet")
            userDefaults.setValue(false, forKey: "is24-HourTime")
            userDefaults.synchronize()
        }
        if selectedButton == self.set24HourTimeButton {
            userDefaults.setValue(true, forKey: "is24-HourTimeSet")
            userDefaults.setValue(true, forKey: "is24-HourTime")
            userDefaults.synchronize()
        }
        self.settingsView.isHidden = true
    }
    
    let portraitHeight:CGFloat = 256.0
    let landscapeHeight:CGFloat = 203.0
    var heightConstraint: NSLayoutConstraint?
    
    override func updateViewConstraints() {
        super.updateViewConstraints()
        
        // Add custom view sizing constraints here
        
        //键盘高度约束代码——来自stackoverflow
        inputView!.removeConstraint(heightConstraint!)
        let screenSize = UIScreen.main.bounds.size
        let screenH = screenSize.height;
        let screenW = screenSize.width;
        let isLandscape =  !(self.view.frame.size.width == screenW * ((screenW < screenH) ? 1 : 0) + screenH * ((screenW > screenH) ? 1 : 0))
        if (isLandscape) {
            heightConstraint!.constant = landscapeHeight;
            inputView!.addConstraint(heightConstraint!)
        } else {
            heightConstraint!.constant = self.portraitHeight;
            inputView!.addConstraint(heightConstraint!)
        }
    }
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        let userDefaults = UserDefaults.standard
//        print(userDefaults.bool(forKey: "is24-HourTimeSet"))
//        if userDefaults.bool(forKey: "is24-HourTimeSet") == false {
//            print("OK")
//        }
        
        
        // Perform custom UI setup here
        self.nextKeyboardButton = UIButton(type: .system)
        
        //self.nextKeyboardButton.setTitle(NSLocalizedString("Next Keyboard", comment: "Title for 'Next Keyboard' button"), for: [])
        self.nextKeyboardButton.setImage(UIImage(systemName: "globe"), for: UIControl.State())
        self.nextKeyboardButton.backgroundColor = UIColor.systemGray
        self.nextKeyboardButton.layer.cornerRadius = 6.0
        //self.nextKeyboardButton.sizeToFit()
        //self.nextKeyboardButton.translatesAutoresizingMaskIntoConstraints = false
        
        self.nextKeyboardButton.addTarget(self, action: #selector(handleInputModeList(from:with:)), for: .allTouchEvents)
        
        self.view.addSubview(self.nextKeyboardButton)
        self.nextKeyboardButton.snp.makeConstraints{(make) in
            make.height.equalTo(40)
            make.width.equalTo(40)
            make.left.equalToSuperview().offset(10)
            make.bottom.equalToSuperview().offset(-10)
        }
        
        //self.nextKeyboardButton.leftAnchor.constraint(equalTo: self.view.leftAnchor).isActive = true
        //self.nextKeyboardButton.bottomAnchor.constraint(equalTo: self.view.bottomAnchor).isActive = true
        
        //时间选择器
        datePicker = UIDatePicker()
        self.view.addSubview(datePicker)
        datePicker.datePickerMode = UIDatePicker.Mode.time
        datePicker.preferredDatePickerStyle = UIDatePickerStyle.wheels
        //datePicker.addTarget(self, action: #selector(datePickerChanged), for: .valueChanged)
        datePicker.snp.makeConstraints{(make) in
            make.center.equalToSuperview()
            make.left.equalToSuperview().offset(60)
            make.right.equalToSuperview().offset(-60)
        }
        
        //输入按钮
        self.inputButton = UIButton(type: UIButton.ButtonType.system)
        self.inputButton.addTarget(self, action: #selector(self.inputFunc), for: UIControl.Event.touchUpInside)
        self.view.addSubview(inputButton)
        self.inputButton.setTitleColor(UIColor.white, for: UIControl.State())
        self.inputButton.backgroundColor = UIColor.systemBlue
        self.inputButton.layer.cornerRadius = 6.0
        self.inputButton.setTitle(NSLocalizedString("Input", comment: "Input"), for: UIControl.State())
        self.inputButton.snp.makeConstraints{(make) in
            make.height.equalTo(40)
            make.width.equalTo(80)
            make.right.equalToSuperview().offset(-10)
            make.bottom.equalToSuperview().offset(-10)
        }
        
        //退格按钮
        self.backspaceButton = UIButton(type: UIButton.ButtonType.system)
        self.backspaceButton.addTarget(self, action: #selector(self.backspaceFunc), for: UIControl.Event.touchUpInside)
        self.view.addSubview(backspaceButton)
        self.backspaceButton.backgroundColor = UIColor.systemGray.withAlphaComponent(0.5)
        self.backspaceButton.layer.cornerRadius = 6.0
        self.backspaceButton.setImage(UIImage(systemName: "delete.left"), for: UIControl.State())
        self.backspaceButton.tintColor = UIColor.white
        self.backspaceButton.snp.makeConstraints{(make) in
            make.height.equalTo(40)
            make.width.equalTo(40)
            make.right.equalToSuperview().offset(-10)
            make.top.equalToSuperview().offset(60)
        }
        
        //四次退格按钮
        self.backspaceX4Button = UIButton(type: UIButton.ButtonType.system)
        self.backspaceX4Button.addTarget(self, action: #selector(self.backspaceX4Func), for: UIControl.Event.touchUpInside)
        self.view.addSubview(backspaceX4Button)
        self.backspaceX4Button.layer.cornerRadius = 6.0
        self.backspaceX4Button.setImage(UIImage(systemName: "delete.left"), for: UIControl.State())
        self.backspaceX4Button.setTitle("x4", for: UIControl.State())
        self.backspaceX4Button.snp.makeConstraints{(make) in
            make.height.equalTo(40)
            make.width.equalTo(60)
            make.right.equalToSuperview().offset(-10)
            make.top.equalToSuperview().offset(10)
        }
        
        //收起键盘按钮
        self.hideKeyboardButton = UIButton(type: UIButton.ButtonType.system)
        self.hideKeyboardButton.addTarget(self, action: #selector(self.hideKeyboardFunc), for: UIControl.Event.touchUpInside)
        self.view.addSubview(hideKeyboardButton)
        self.hideKeyboardButton.layer.cornerRadius = 6.0
        self.hideKeyboardButton.setImage(UIImage(systemName: "keyboard.chevron.compact.down"), for: UIControl.State())
        self.hideKeyboardButton.snp.makeConstraints{(make) in
            make.height.equalTo(40)
            make.width.equalTo(40)
            make.left.equalToSuperview().offset(10)
            make.top.equalToSuperview().offset(10)
        }
        //12/24小时制切换按钮（设置按钮）
        self.settingsButton = UIButton(type: UIButton.ButtonType.system)
        self.settingsButton.addTarget(self, action: #selector(self.showSettingsView), for: UIControl.Event.touchUpInside)
        self.view.addSubview(settingsButton)
        self.settingsButton.layer.cornerRadius = 6.0
        if userDefaults.bool(forKey: "is24-HourTime") == true {
            self.settingsButton.setImage(UIImage(systemName: "clock"), for: UIControl.State())
        }else{
            self.settingsButton.setImage(UIImage(systemName: "clock.fill"), for: UIControl.State())
        }
        self.settingsButton.snp.makeConstraints{(make) in
            make.height.equalTo(40)
            make.width.equalTo(40)
            make.left.equalToSuperview().offset(10)
            make.top.equalToSuperview().offset(60)
        }
        
        //键盘高度约束代码——来自stackoverflow
        heightConstraint = NSLayoutConstraint(item: self.inputView as Any, attribute: NSLayoutConstraint.Attribute.height, relatedBy: NSLayoutConstraint.Relation.equal, toItem: nil, attribute: NSLayoutConstraint.Attribute.notAnAttribute, multiplier: 1.0, constant: portraitHeight)
        heightConstraint!.priority = UILayoutPriority(rawValue: 999.0)
        
        if userDefaults.bool(forKey: "is24-HourTimeSet") == false {
            showSettingsView()
        }
    }
    
    override func viewWillLayoutSubviews() {
        self.nextKeyboardButton.isHidden = !self.needsInputModeSwitchKey
        super.viewWillLayoutSubviews()
    }
    
    override func textWillChange(_ textInput: UITextInput?) {
        // The app is about to change the document's contents. Perform any preparation here.
    }
    
    override func textDidChange(_ textInput: UITextInput?) {
        // The app has just changed the document's contents, the document context has been updated.
        
        //基于键盘背景颜色设定按钮颜色
        var textColor: UIColor
        var backgroundColor: UIColor
        let proxy = self.textDocumentProxy
        if proxy.keyboardAppearance == UIKeyboardAppearance.dark {
            textColor = UIColor.white
        } else {
            textColor = UIColor.black
        }
        self.nextKeyboardButton.setTitleColor(textColor, for: [])
        //self.backspaceButton.setTitleColor(textColor, for: [])
        self.backspaceX4Button.setTitleColor(textColor, for: [])
        self.nextKeyboardButton.tintColor = textColor
        self.backspaceButton.tintColor = textColor
        self.backspaceX4Button.tintColor = textColor
        self.hideKeyboardButton.tintColor = textColor
        self.settingsButton.tintColor = textColor
        
        if proxy.keyboardAppearance == UIKeyboardAppearance.dark {
            backgroundColor = UIColor.systemGray.withAlphaComponent(0.5)
        } else {
            backgroundColor = UIColor.white
        }
        self.nextKeyboardButton.backgroundColor = backgroundColor
        self.backspaceButton.backgroundColor = backgroundColor
        self.backspaceX4Button.backgroundColor = backgroundColor
        self.hideKeyboardButton.backgroundColor = backgroundColor
        self.settingsButton.backgroundColor = backgroundColor
        
//        if proxy.keyboardAppearance == UIKeyboardAppearance.dark {
//            self.settingsView.backgroundColor = UIColor.black
//        } else {
//            self.settingsView.backgroundColor = UIColor.white
//        }
    }

}
