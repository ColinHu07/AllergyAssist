// https://www.youtube.com/watch?v=_U6_l58Cv4E
//  ViewController.swift
//  Allergy Without StoryBoard
//
//  Created by Colin Hu on 1/2/23.
//

import Vision
import UIKit

enum AType{
    case nut
}

enum ALevel {
    case easy
    case medium
    case hard
}

class Allergy_Elements {
    //class variable
    let type : AType
    let level : ALevel
    //constructor
    init(type: AType, level: ALevel) {
        self.type = type
        self.level = level
    }
    
    //method
    public func Launch_Alert(){
        print("Allergies contained in this product!")
    }
    
    public func getType() -> AType{
        return self.type
    }
}
//data base to store suspicious elements
var allergy_elements = [Allergy_Elements(type: AType.nut, level: ALevel.medium)]
let sample_db = ["123", "0", "public"]

enum Occupation {
    case student
    case proffesional
}

class Account{
    let name : String?
    let age : Int?
    var Occupation : Occupation?
    var Allergy_Categories : [Allergy_Elements]?
    
    
    init (name : String, age : Int, Allergy_Categories: [Allergy_Elements]){
        self.name = name
        self.age = age
        self.Allergy_Categories = Allergy_Categories
    }
    
    private func insert_EI(){
        for _ in 0..<5{
            self.Allergy_Categories?.append(Allergy_Elements(type: AType.nut, level: ALevel.easy))
        }
    }
}

class ViewController: UIViewController {
    var count = 0;
    
    private let label: UILabel = {
         let label = UILabel()
         label.numberOfLines = 0
         label.textAlignment = .center
         label.text = "Allergy Assist"

         return label
     }()
    
    private let appName: UILabel = {
         let appName = UILabel()
         appName.textAlignment = .center
         appName.font = UIFont.boldSystemFont(ofSize: 30)
         appName.text = "Allergy Assist"
         
         return appName
     }()
     
     private let imageView: UIImageView = {
         let imageView = UIImageView()
         imageView.image = UIImage(named: "Cover")
         imageView.alignmentRectInsets
         imageView.contentMode = .scaleAspectFit
         return imageView
     }()
     
     override func viewDidLoad(){
         super.viewDidLoad()
         view.backgroundColor = UIColor.systemBackground
         // we're going to use auto-layout
         appName.translatesAutoresizingMaskIntoConstraints = false
         imageView.translatesAutoresizingMaskIntoConstraints = false
         log_in.translatesAutoresizingMaskIntoConstraints = false
         scan_barcode.translatesAutoresizingMaskIntoConstraints = false
         scan_label.translatesAutoresizingMaskIntoConstraints = false
        
         view.addSubview(appName)
         view.addSubview(imageView)
         view.addSubview(log_in)
         view.addSubview(scan_barcode)
         view.addSubview(scan_label)
        
//         start()
         let safeG = view.safeAreaLayoutGuide
         NSLayoutConstraint.activate([
            appName.topAnchor.constraint(equalTo: safeG.topAnchor,constant:75.0),
            appName.widthAnchor.constraint(equalTo: safeG.widthAnchor,constant: 0.0),
            appName.heightAnchor.constraint(equalTo: safeG.heightAnchor, multiplier: 0.05),
            imageView.topAnchor.constraint(equalTo: appName.bottomAnchor,constant:5.0),
            imageView.leftAnchor.constraint(equalTo: safeG.leftAnchor,constant: 5.0),
            imageView.widthAnchor.constraint(equalTo: safeG.widthAnchor,constant: -10.0),
            imageView.heightAnchor.constraint(equalTo: safeG.widthAnchor, multiplier: 0.75),
            log_in.topAnchor.constraint(equalTo: imageView.bottomAnchor,constant:25.0),
            log_in.widthAnchor.constraint(equalTo: safeG.widthAnchor,multiplier: 0.5),
            log_in.centerXAnchor.constraint(equalTo: safeG.centerXAnchor),
            log_in.heightAnchor.constraint(equalTo: safeG.heightAnchor, multiplier: 0.05),
            scan_barcode.topAnchor.constraint(equalTo: log_in.bottomAnchor,constant:35.0),
            scan_barcode.widthAnchor.constraint(equalTo: safeG.widthAnchor,multiplier: 0.5),
            scan_barcode.centerXAnchor.constraint(equalTo: safeG.centerXAnchor),
            scan_barcode.heightAnchor.constraint(equalTo: safeG.heightAnchor, multiplier: 0.05),
            scan_label.topAnchor.constraint(equalTo: scan_barcode.bottomAnchor,constant:35.0),
            scan_label.widthAnchor.constraint(equalTo: safeG.widthAnchor,multiplier: 0.5),
            scan_label.centerXAnchor.constraint(equalTo: safeG.centerXAnchor),
            scan_label.heightAnchor.constraint(equalTo: safeG.heightAnchor, multiplier: 0.05),
         ])
    }
    
    private func start(){
        log_in.frame = CGRect(x : 100, y: 475, width: 200, height: 48 )
        view.addSubview(log_in)
        scan_barcode.frame = CGRect(x : 100, y: 575, width: 200, height: 48 )
        view.addSubview(scan_barcode)
        scan_label.frame = CGRect(x : 100, y: 675, width: 200, height: 48 )
        view.addSubview(scan_label)
    }
    
    let log_in : UIButton = {
        let si = UIButton()
        si.setTitle("Users", for: .normal)
        si.setImage(UIImage(systemName: "person"), for: .normal)
        si.backgroundColor = UIColor.systemGreen
        si.layer.cornerRadius = 10
        si.addTarget(self, action: #selector(UserSetting), for : .touchUpInside)
        return si
    }()
    
    let scan_barcode : UIButton = {
        let sb = UIButton()
        sb.setTitle("Scan Barcode", for: .normal)
        sb.setImage(UIImage(systemName: "barcode"), for: .normal)
        sb.backgroundColor = UIColor.systemOrange
        sb.layer.cornerRadius = 10
        sb.addTarget(self, action: #selector(Scan_Barcode), for : .touchUpInside)
        return sb
    }()
    
    let scan_label : UIButton = {
        let sl = UIButton()
        sl.setTitle("Scan Label", for: .normal)
        sl.setImage(UIImage(systemName: "camera"), for: .normal)
        sl.backgroundColor = UIColor.systemOrange
        sl.layer.cornerRadius = 10
        sl.addTarget(self, action: #selector(Scan_Label), for : .touchUpInside)
        return sl
    }()
    
    @objc func UserSetting(sender : UIButton){
        //pushing the current VC to another T(x) --->  X
        //step one : instance or object declaration
        let vc = UserAccountInfo()
        vc.modalPresentationStyle = .fullScreen
        self.present(vc, animated : true)
    }
    
    @objc func Scan_Label(sender : UIButton){
        //pushing the current VC to another T(x) --->  X
        //step one : instance or object declaration
        let vc = ScanLabel()
        vc.modalPresentationStyle = .fullScreen
        self.present(vc, animated : true)
        
    }
    
    @objc func Scan_Barcode(sender : UIButton){
        //pushing the current VC to another T(x) --->  X
        //step one : instance or object declaration
        let vc = ScanBarcode()
        vc.modalPresentationStyle = .fullScreen
        self.present(vc, animated : true)
        
    }
     
    private func recognizeText(image: UIImage?) {
        guard let cgImage = image?.cgImage else {
            fatalError("could not get image")
        }
        
        //Handler
        let handler = VNImageRequestHandler(cgImage: cgImage, options: [:])
        //Request
        let request = VNRecognizeTextRequest { [weak self] request, error in
            guard let observations = request.results as? [VNRecognizedTextObservation],
                  error == nil else {
                return
            }
            let text = observations.compactMap({
                $0.topCandidates(1).first?.string
            }).joined(separator: " ,")
            
            DispatchQueue.main.async {
                self?.label.text = text
            }
        }
        //Process the Request
        do {
            try handler.perform([request])
        }
        catch{
            label.text = ("\(error)")
        }
    }
}

enum Race{
    case Asian
    case Black
    case Latino
    case White
    case Other
}

class User {
    var email : String
    var name : String
    var password : String
    var race : Race
    init (email : String, name : String, password : String, race : Race){
        self.email = email
        self.name = name
        self.password = password
        self.race = Race.Other
    }
}

class RegistrationVC : UIViewController {
    let db_user = UserDefaults.standard
    var dict = UserDefaults.standard.dictionary(forKey: "UserDB")
    let email_input : UITextView = {
        let tx = UITextView()
        tx.isUserInteractionEnabled = true
        tx.layer.borderWidth = 2
        tx.layer.borderColor = UIColor.systemBlue.cgColor
        return tx
    }()
    
    let name_input : UITextView = {
        let tx1 = UITextView()
        tx1.isUserInteractionEnabled = true
        tx1.layer.borderWidth = 2
        tx1.layer.borderColor = UIColor.systemBlue.cgColor
        return tx1
    }()
    
    let password_input : UITextView = {
        let tx2 = UITextView()
        tx2.isUserInteractionEnabled = true
        tx2.layer.borderWidth = 2
        tx2.layer.borderColor = UIColor.systemBlue.cgColor
        return tx2
    }()
    
    var user = User(email: "", name: "", password: "", race: Race.Asian)
    
    @objc func submit() {
        guard let txt = email_input.text else {return}
        guard let txt1 = name_input.text else {return}
        guard let txt2 = password_input.text else {return}

        user.email = txt
        user.name =  txt1
        user.password = txt2
//        var myAvoid = ["Shellfish","Egg","Peanut","Tree Nut","Dairy","Fish","Sesame","Soybean","Wheat","Additive","Seed","Meat","Fruit"]
        var myAvoid:[String] = []
        var myLimit:[String] = []
        var myUnDesired:[String] = []
        
        if var dt = UserDefaults.standard.dictionary(forKey: "UserDB"){
            if let arr = dt[user.name] as? [[String]]{
                myAvoid = arr[1]
                myLimit = arr[2]
                myUnDesired = arr[3]
            } else {}
            dt[txt1]=[[txt, txt2], myAvoid, myLimit, myUnDesired]
            db_user.setValue(dt, forKey: "UserDB")
        } else {
            let dt = [txt1:[[txt,txt2], myAvoid, myLimit, myUnDesired]]
            db_user.setValue(dt, forKey: "UserDB")
        }

        let vc = UserAccountInfo()
        vc.user = self.user
        vc.modalPresentationStyle = .fullScreen
        self.present(vc, animated: true)
    }
    
    @objc func setAllergyProfile() {
        guard let txt = email_input.text else {return}
        guard let txt1 = name_input.text else {return}
        guard let txt2 = password_input.text else {return}
        user.email = txt
        user.name =  txt1
        user.password = txt2
        
        let vc = myAllergens()
        vc.user = self.user
        vc.modalPresentationStyle = .fullScreen
        self.present(vc, animated: true)
    }
    
    override func viewDidLoad() {
        super.viewDidLoad()
        view.backgroundColor = UIColor.systemBackground
        view.addSubview(SaveButton)
        view.addSubview(UserAccount)
        SaveButton.translatesAutoresizingMaskIntoConstraints = false
        UserAccount.translatesAutoresizingMaskIntoConstraints = false
        let safeG = view.safeAreaLayoutGuide
        NSLayoutConstraint.activate([
            UserAccount.topAnchor.constraint(equalTo: safeG.topAnchor,constant:5.0),
            UserAccount.widthAnchor.constraint(equalTo: safeG.widthAnchor,multiplier: 0.75),
            UserAccount.heightAnchor.constraint(equalToConstant: 30.0),
            SaveButton.topAnchor.constraint(equalTo: safeG.topAnchor,constant:5.0),
            SaveButton.leftAnchor.constraint(equalTo: UserAccount.rightAnchor,constant: 10.0),
            SaveButton.widthAnchor.constraint(equalTo: safeG.widthAnchor,multiplier: 0.2),
            SaveButton.heightAnchor.constraint(equalToConstant: 30.0),
        ])
        start3()
//        for item in res {
//            item.addTarget(self, action: #selector(SelectingRace(sender: )), for: .touchUpInside)
//            view.addSubview(item)
//        }
        navi()
    }
    
    let races = ["Asian", "Black", "Latino", "White", "Other"]
    lazy var res = SelectRace(arr: races,
                              n: races.count,
                              c: UIColor.systemBlue,
                              s: (view.frame.width/CGFloat(races.count)) * 0.85,
                              y: 170,
                              m: 1.2)
    
    lazy var SaveButton : UIButton = {
        let SB = UIButton()
        SB.setTitle("Save", for: .normal)
        SB.backgroundColor = UIColor.systemGreen
        SB.layer.cornerRadius = 10
        SB.addTarget(self, action: #selector(submit), for : .touchUpInside)
        return SB
    }()
    
    func SelectRace (arr : [String], n : Int, c : UIColor, s : CGFloat, y : CGFloat, m : CGFloat) -> [UIButton] {
        var res = [UIButton]()
        for i in 0..<n {
            let bt = UIButton()
            let x : CGFloat = CGFloat(i) * s * m + 10
            bt.frame = CGRect(x: x-5, y: y+100, width: s-10, height:2*s/5)
            bt.tag = i
            bt.setTitle(arr[i], for: .normal)
            bt.backgroundColor = c
            res.append(bt)
        }
        return res
    }
    
    var isPicked : [Bool] = [false,false,false,false,false]
    @objc func SelectingRace(sender : UIButton) {
        // implement algorithm to make each button work
        // check if the button is selected
        // if yes, then turn other 3s off
        // turn the currect button on
        sender.isSelected = true
        let index = sender.tag
        for i in 0..<res.count {
            if i == index {
                isPicked[i] = true
                res[i].isSelected = isPicked[i]
                res[i].backgroundColor = .green
            }else{
                isPicked[i] = false
                res[i].isSelected = isPicked[i]
                res[i].backgroundColor = .gray
            }
        }
        print(isPicked)
        print(user)
        //user["Race"] = sender.titleLabel?.text
        
    }
    
    let SetUpMyAllergenProfile : UIButton = {
        let SUMAP = UIButton()
        SUMAP.setTitle("Set Up My Allergen Profile", for: .normal)
        SUMAP.backgroundColor = UIColor.systemGreen
        SUMAP.layer.cornerRadius = 10
        SUMAP.addTarget(self, action: #selector(setAllergyProfile), for : .touchUpInside)
        return SUMAP
    }()
    
    private func start3(){
        view.addSubview(userName)
        name_input.text = user.name
        view.addSubview(name_input)
        view.addSubview(emailAccount)
        email_input.text = user.email
        view.addSubview(email_input)
//        view.addSubview(passwordString)
        password_input.text = user.password
//        view.addSubview(password_input)
        view.addSubview(Finalize)
        view.addSubview(SetUpMyAllergenProfile)
        
        emailAccount.translatesAutoresizingMaskIntoConstraints = false
        email_input.translatesAutoresizingMaskIntoConstraints = false
        userName.translatesAutoresizingMaskIntoConstraints = false
        name_input.translatesAutoresizingMaskIntoConstraints = false
//        passwordString.translatesAutoresizingMaskIntoConstraints = false
//        password_input.translatesAutoresizingMaskIntoConstraints = false
        Finalize.translatesAutoresizingMaskIntoConstraints = false
        SetUpMyAllergenProfile.translatesAutoresizingMaskIntoConstraints = false
        let safeG = view.safeAreaLayoutGuide
        NSLayoutConstraint.activate([
            userName.topAnchor.constraint(equalTo: safeG.topAnchor,constant: 50.0),
            userName.leftAnchor.constraint(equalTo: safeG.leftAnchor,constant: 10.0),
            userName.widthAnchor.constraint(equalTo: safeG.widthAnchor,multiplier: 0.75),
            userName.heightAnchor.constraint(equalToConstant: 20.0),
            name_input.topAnchor.constraint(equalTo: userName.bottomAnchor,constant:5.0),
            name_input.leftAnchor.constraint(equalTo: safeG.leftAnchor,constant: 10.0),
            name_input.widthAnchor.constraint(equalTo: safeG.widthAnchor,multiplier: 0.9),
            name_input.heightAnchor.constraint(equalToConstant: 30.0),
            emailAccount.topAnchor.constraint(equalTo: name_input.bottomAnchor,constant: 10.0),
            emailAccount.leftAnchor.constraint(equalTo: safeG.leftAnchor,constant: 10.0),
            emailAccount.widthAnchor.constraint(equalTo: safeG.widthAnchor,multiplier: 0.75),
            emailAccount.heightAnchor.constraint(equalToConstant: 20.0),
            email_input.topAnchor.constraint(equalTo: emailAccount.bottomAnchor,constant:5.0),
            email_input.leftAnchor.constraint(equalTo: safeG.leftAnchor,constant: 10.0),
            email_input.widthAnchor.constraint(equalTo: safeG.widthAnchor,multiplier: 0.9),
            email_input.heightAnchor.constraint(equalToConstant: 30.0),
//            passwordString.topAnchor.constraint(equalTo: email_input.bottomAnchor,constant: 10.0),
//            passwordString.leftAnchor.constraint(equalTo: safeG.leftAnchor,constant: 10.0),
//            passwordString.widthAnchor.constraint(equalTo: safeG.widthAnchor,multiplier: 0.75),
//            passwordString.heightAnchor.constraint(equalToConstant: 20.0),
//            password_input.topAnchor.constraint(equalTo: passwordString.bottomAnchor,constant:5.0),
//            password_input.leftAnchor.constraint(equalTo: safeG.leftAnchor,constant: 10.0),
//            password_input.widthAnchor.constraint(equalTo: safeG.widthAnchor,multiplier: 0.9),
//            password_input.heightAnchor.constraint(equalToConstant: 30.0),
            Finalize.topAnchor.constraint(equalTo: email_input.bottomAnchor,constant: 10.0),
            Finalize.leftAnchor.constraint(equalTo: safeG.leftAnchor,constant: 10.0),
            Finalize.widthAnchor.constraint(equalTo: safeG.widthAnchor,multiplier: 0.9),
            Finalize.heightAnchor.constraint(equalToConstant: 50.0),
            SetUpMyAllergenProfile.topAnchor.constraint(equalTo: Finalize.bottomAnchor,constant:5.0),
            SetUpMyAllergenProfile.centerXAnchor.constraint(equalTo: safeG.centerXAnchor,constant: 0.0),
            SetUpMyAllergenProfile.widthAnchor.constraint(equalTo: safeG.widthAnchor,multiplier: 0.6),
            SetUpMyAllergenProfile.heightAnchor.constraint(equalToConstant: 30.0),
        ])
    }
    
    private let UserAccount: UILabel = {
        let userAccount = UILabel()
        userAccount.textAlignment = .center
        userAccount.font = UIFont.boldSystemFont(ofSize: 25)
        userAccount.text = "User Profile"
        return userAccount
    }()
    
    private let emailAccount: UILabel = {
        let email = UILabel()
        email.frame = CGRect (
            x: 100,
            y: 100,
            width: 200,
            height: 48)
        email.numberOfLines = 0
        email.font = UIFont.boldSystemFont(ofSize: 12)
        email.text = "Enter Your Email"
        return email
    }()
    
    private let userName: UILabel = {
        let username = UILabel()
        username.frame = CGRect (
            x: 100,
            y: 100,
            width: 200,
            height: 48)
        username.numberOfLines = 0
        username.font = UIFont.boldSystemFont(ofSize: 12)
        username.text = "Enter Your Name"
        return username
    }()
    
    private let passwordString: UILabel = {
        let password = UILabel()
        password.frame = CGRect (
            x: 100,
            y: 100,
            width: 200,
            height: 48)
        password.numberOfLines = 0
        password.font = UIFont.boldSystemFont(ofSize: 12)
        password.text = "Password"
        return password
    }()
    
    private let Finalize: UILabel = {
        let finalize = UILabel()
        finalize.frame = CGRect (
            x: 100,
            y: 100,
            width: 200,
            height: 96)
        finalize.numberOfLines = 3
        finalize.textAlignment = .center
        finalize.font = UIFont.boldSystemFont(ofSize: 14)
        finalize.text = "Finalize your personalized list of ingredients that you eat, limit, and avoid based on your selections."
        return finalize
    }()

    let home_bt : UIButton = {
        let bt = UIButton()
        bt.setImage(UIImage(systemName: "house"), for: .normal)
        bt.frame = CGRect(x: bt.frame.origin.x, y: bt.frame.origin.y, width: 50, height: 50)
        bt.setTitle("Home", for: .normal)
        bt.setTitleColor(UIColor.systemBlue, for: .normal)
        bt.titleLabel?.font = UIFont.boldSystemFont(ofSize: 12)
        bt.imageEdgeInsets = UIEdgeInsets(top: 0, left: 20, bottom: 20, right: 0)
        bt.titleEdgeInsets = UIEdgeInsets(top: 20, left: -10, bottom: 0, right: 0)
        bt.addTarget(self, action: #selector(home), for: .touchUpInside)
        return bt
    }()
    
    let user_bt : UIButton = {
        let bt = UIButton()
        bt.setImage(UIImage(systemName: "person"), for: .normal)
        bt.frame = CGRect(x: bt.frame.origin.x, y: bt.frame.origin.y, width: 50, height: 50)
        bt.setTitle("User", for: .normal)
        bt.setTitleColor(UIColor.systemBlue, for: .normal)
        bt.titleLabel?.font = UIFont.boldSystemFont(ofSize: 12)
        bt.imageEdgeInsets = UIEdgeInsets(top: 0, left: 25, bottom: 20, right: 0)
        bt.titleEdgeInsets = UIEdgeInsets(top: 20, left: 0, bottom: 0, right: 0)
        bt.addTarget(self, action: #selector(User_Account), for: .touchUpInside)
        return bt
    }()
    
    let sb_bt : UIButton = {
        let bt = UIButton()
        bt.setImage(UIImage(systemName: "barcode"), for: .normal)
        bt.frame = CGRect(x: bt.frame.origin.x, y: bt.frame.origin.y, width: 80, height: 50)
        bt.setTitle("ScanBarcode", for: .normal)
        bt.setTitleColor(UIColor.systemBlue, for: .normal)
        bt.titleLabel?.font = UIFont.boldSystemFont(ofSize: 12)
        bt.imageEdgeInsets = UIEdgeInsets(top: 0, left: 30, bottom: 20, right: 0)
        bt.titleEdgeInsets = UIEdgeInsets(top: 20, left: -20, bottom: 0, right: 0)
        bt.addTarget(self, action: #selector(Scan_Barcode), for: .touchUpInside)
        return bt
    }()
    let sl_bt : UIButton = {
        let bt = UIButton()
        bt.setImage(UIImage(systemName: "camera"), for: .normal)
        bt.frame = CGRect(x: bt.frame.origin.x, y: bt.frame.origin.y, width: 80, height: 50)
        bt.setTitle("ScanLabel", for: .normal)
        bt.setTitleColor(UIColor.systemBlue, for: .normal)
        bt.titleLabel?.font = UIFont.boldSystemFont(ofSize: 12)
        bt.imageEdgeInsets = UIEdgeInsets(top: 0, left: 30, bottom: 20, right: 0)
        bt.titleEdgeInsets = UIEdgeInsets(top: 20, left: -20, bottom: 0, right: 0)
        bt.addTarget(self, action: #selector(Scan_Label), for: .touchUpInside)
        return bt
    }()
    
    private func navi(){
        home_bt.translatesAutoresizingMaskIntoConstraints = false
        user_bt.translatesAutoresizingMaskIntoConstraints = false
        sb_bt.translatesAutoresizingMaskIntoConstraints = false
        sl_bt.translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(home_bt)
        view.addSubview(user_bt)
        view.addSubview(sb_bt)
        view.addSubview(sl_bt)
        let safeG = view.safeAreaLayoutGuide
        NSLayoutConstraint.activate([
            home_bt.bottomAnchor.constraint(equalTo: safeG.bottomAnchor,constant: -10.0),
            home_bt.rightAnchor.constraint(equalTo: user_bt.leftAnchor, constant: -20.0),
            home_bt.widthAnchor.constraint(equalToConstant: 50.0),
            home_bt.heightAnchor.constraint(equalToConstant: 50.0),
            user_bt.bottomAnchor.constraint(equalTo: safeG.bottomAnchor,constant: -10.0),
            user_bt.centerXAnchor.constraint(equalTo: safeG.centerXAnchor, constant: -80.0),
            user_bt.widthAnchor.constraint(equalToConstant: 50.0),
            user_bt.heightAnchor.constraint(equalToConstant: 50.0),
            sb_bt.bottomAnchor.constraint(equalTo: safeG.bottomAnchor,constant: -10.0),
            sb_bt.centerXAnchor.constraint(equalTo: safeG.centerXAnchor, constant: 20.0),
            sb_bt.widthAnchor.constraint(equalToConstant: 80.0),
            sb_bt.heightAnchor.constraint(equalToConstant: 50.0),
            sl_bt.bottomAnchor.constraint(equalTo: safeG.bottomAnchor,constant: -10.0),
            sl_bt.leftAnchor.constraint(equalTo: sb_bt.rightAnchor, constant: 20.0),
            sl_bt.widthAnchor.constraint(equalToConstant: 80.0),
            sl_bt.heightAnchor.constraint(equalToConstant: 50.0),
        ])
    }
    
    @objc func home(sender : UIButton){
        let vc = ViewController()
        vc.modalPresentationStyle = .fullScreen
        self.present(vc, animated: true)
    }
    @objc func User_Account(sender : UIButton){
        //pushing the current VC to another T(x) --->  X
        //step one : instance or object declaration
        let vc = UserAccountInfo()
        vc.modalPresentationStyle = .fullScreen
        self.present(vc, animated : true)
    }
    
    @objc func Scan_Label(sender : UIButton){
        //pushing the current VC to another T(x) --->  X
        //step one : instance or object declaration
        let vc = ScanLabel()
        vc.modalPresentationStyle = .fullScreen
        self.present(vc, animated : true)
    }
    
    @objc func Scan_Barcode(sender : UIButton){
        //pushing the current VC to another T(x) --->  X
        //step one : instance or object declaration
        let vc = ScanBarcode()
        vc.modalPresentationStyle = .fullScreen
        self.present(vc, animated : true)
    }
}
