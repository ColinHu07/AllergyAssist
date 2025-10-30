//
//  myAllergens.swift
//  Allergy Without StoryBoard
//
//  Created by Owen Hu on 2/12/23.
//

import UIKit
class myAllergens: UIViewController, UITextFieldDelegate {
    var user = User(email: "", name: "", password: "", race: Race.Asian)
    lazy var dict = UserDefaults.standard.dictionary(forKey: "UserDB")
    let allergens : [[String]] = [["Shellfish","+"],
                                  ["Egg",""],
                                  ["Peanut",""],
                                  ["Tree Nut","+"],
                                  ["Dairy",""],
                                  ["Fish",""],
                                  ["Sesame",""],
                                  ["Soybean",""],
                                  ["Wheat",""],
                                  ["Additive","+"],
                                  ["Seed","+"],
                                  ["Meat","+"],
                                  ["Fruit","+"]]
    let subCategory : [[String]] = [["Shellfish","Crustaceans","Mollusks"],
                                  ["Egg"],
                                  ["Peanut"],
                                  ["Tree Nut","Almond","Beech nut","Brazil nut","Butternut","Bush","Cashew","Chestnut","Chinquapin","Coconut","Filbert","Ginkgo","Hazelnut","Hickory","Macadamia nut","Pecan","Pili nut","Pine nut","Pinon nut","Pistachio","Shea nut","Walnut"],
                                  ["Dairy"],
                                  ["Fish"],
                                  ["Sesame"],
                                  ["Soybean"],
                                  ["Wheat"],
                                  ["Additive","Monosodium glutamate","Yellow Dye #5","FD&C Blue No. 2","Food preservative","Aspartame","Sucrose", "Artificial sweetener","Caffeine"],
                                  ["Seed","Sesame seed","Sunflower seed","Cocoa","Quinoa"],
                                  ["Meat","Beaf","Poultry","Lamb","Duck","Goat"],
                                  ["Fruit","Apple","Peach","Kiwi","Acerola","Apricot","Banana", "Cherry","Date","Fig","Grape","Lychee","Mango","Melon","Orange","Pear","Persimmon","Pineapple","Pomegranate","Prune","Strawberry","Tomato","Celery","Asparagus","Avocado","Bell pepper","Cabbage","Carrot","Lettuce","Potato","Pumpkin","Turnip","Zucchini"]]
    let pageTitle = UILabel()
    let warning = UILabel()
    let segmentItems = ["Avoid", "Limit this", "Can eat"]
    var myAvoid:[String] = []
//    var myAvoid = ["Shellfish","Egg","Peanut","Tree Nut","Dairy","Fish","Sesame","Soybean","Wheat","Additive","Seed","Meat","Fruit"]
    var myLimit:[String] = []
    var myUnDesired:[String] = []
    let scrollView = UIScrollView()
    var sgControl: [UISegmentedControl] = []
    let unDesiredlb: UILabel = {
        let unDeiredlb = UILabel()
        unDeiredlb.numberOfLines = 2
        unDeiredlb.textAlignment = .center
        unDeiredlb.font = UIFont.boldSystemFont(ofSize: 15)
        unDeiredlb.text = "Please add any other allergens or intolerances you might have, and  separate them by comma."
        return unDeiredlb
     }()
    let unDesiredIngs:UITextField = {
        let txt = UITextField()
        txt.isUserInteractionEnabled = true
        txt.leftView = UIView(frame: CGRect(x: 0, y: 0, width: 5, height: 40))
        txt.leftViewMode = .always
        txt.rightView = UIView(frame: CGRect(x: 0, y: 0, width: 5, height: 40))
        txt.rightViewMode = .always
        txt.returnKeyType = UIReturnKeyType.done
        txt.layer.borderWidth = 2
        txt.layer.borderColor = UIColor.systemBlue.cgColor
        return txt
    }()
    
    override func viewDidLoad() {
        super.viewDidLoad()
        unDesiredIngs.delegate = self
        // Do any additional setup after loading the view.
        view.backgroundColor = UIColor.systemBackground
        //setup layout
        pageTitle.font = UIFont.boldSystemFont(ofSize: 25)
        pageTitle.textAlignment = .center
        pageTitle.text = "My Allergens"
        warning.font = UIFont.boldSystemFont(ofSize: 20)
        warning.backgroundColor = UIColor.yellow
        warning.textColor = UIColor.red
        warning.textAlignment = .center
        warning.numberOfLines = 2
        warning.text = "Avoid it if you are not sure!!!\nPlease consult with your allergist."
        
        // create a vertical stack view to hold the rows of buttons
        let verticalStackView = UIStackView()
        verticalStackView.axis = .vertical
        
        // we're going to use auto-layout
        pageTitle.translatesAutoresizingMaskIntoConstraints = false
        warning.translatesAutoresizingMaskIntoConstraints = false
        scrollView.translatesAutoresizingMaskIntoConstraints = false
        save_pf_bt.translatesAutoresizingMaskIntoConstraints = false
        verticalStackView.translatesAutoresizingMaskIntoConstraints = false
        
        view.addSubview(pageTitle)
        view.addSubview(save_pf_bt)
        view.addSubview(warning)
        
        // add Scrollview to view
        view.addSubview(scrollView)
        
        // add stack view to scrollView
        scrollView.addSubview(verticalStackView)
        
        for _ in 0..<allergens.count{
            sgControl.append(UISegmentedControl(items: segmentItems))
        }
        
        if let arr = dict?[user.name] as? [[String]]{
            myAvoid = arr[1]
            myLimit = arr[2]
            myUnDesired = arr[3]
        }else{
        }
        
        for i in 0..<allergens.count{
            // add row
            let row = UIStackView()
            // add it to the vertical stack view
            verticalStackView.addArrangedSubview(row)
            verticalStackView.setCustomSpacing(15, after: row)
            let lb = UILabel()
            lb.font = UIFont.boldSystemFont(ofSize: 20)
            lb.textAlignment = .left
            lb.text = allergens[i][0]
            row.addArrangedSubview(lb)
            row.setCustomSpacing(5, after: lb)
            NSLayoutConstraint.activate([
                lb.widthAnchor.constraint(equalToConstant: 90.0),
                lb.heightAnchor.constraint(equalToConstant: 30.0),
            ])
            
            let bt0 = UIButton()
            if allergens[i][1]=="+"{
                bt0.setTitle(allergens[i][1], for: .normal)
                bt0.titleLabel?.font = UIFont.boldSystemFont(ofSize: 30)
                //                bt0.frame = CGRectMake(0, 0, 20, 20)
                //                bt0.clipsToBounds = true
                bt0.layer.cornerRadius = 15
                bt0.backgroundColor = .systemGreen
                switch (allergens[i][0]) {
                case "Shellfish":
                    bt0.addTarget(self, action: #selector(Shellfish), for: .touchUpInside)
                    break
                case "Tree Nut":
                    bt0.addTarget(self, action: #selector(TreeNut), for: .touchUpInside)
                    break
                case "Additive":
                    bt0.addTarget(self, action: #selector(Additive), for: .touchUpInside)
                    break
                case "Seed":
                    bt0.addTarget(self, action: #selector(Seed), for: .touchUpInside)
                    break
                case "Meat":
                    bt0.addTarget(self, action: #selector(Meat), for: .touchUpInside)
                    break
                case "Fruit":
                    bt0.addTarget(self, action: #selector(Fruit), for: .touchUpInside)
                    break
                default:
                    break
                }
            }
            row.addArrangedSubview(bt0)
            row.setCustomSpacing(5, after: bt0)
            NSLayoutConstraint.activate([
                bt0.widthAnchor.constraint(equalToConstant: 30.0),
                bt0.heightAnchor.constraint(equalToConstant: 30.0),
            ])

            sgControl[i].addTarget(self, action: #selector(segmentControl(_:)), for: .valueChanged)
            sgControl[i].tag = i
            if myAvoid.contains(allergens[i][0]){
                sgControl[i].selectedSegmentIndex = 0
            } else if myLimit.contains(allergens[i][0]){
                sgControl[i].selectedSegmentIndex = 1
            } else {
                sgControl[i].selectedSegmentIndex = 2
            }
            row.addArrangedSubview(sgControl[i])
            NSLayoutConstraint.activate([
                sgControl[i].widthAnchor.constraint(equalToConstant: 240.0),
                sgControl[i].heightAnchor.constraint(equalToConstant: 30.0),
            ])
        }
        
        let otherRow = UIStackView()
        // add it to the vertical stack view
        verticalStackView.addArrangedSubview(otherRow)
//        verticalStackView.setCustomSpacing(5, after: otherRow)
        let otherlb = UILabel()
        otherlb.font = UIFont.boldSystemFont(ofSize: 20)
        otherlb.textAlignment = .left
        otherlb.text = "Other"
        otherRow.addArrangedSubview(otherlb)
        otherRow.setCustomSpacing(5, after: otherlb)
        NSLayoutConstraint.activate([
            otherlb.widthAnchor.constraint(equalToConstant: 90.0),
            otherlb.heightAnchor.constraint(equalToConstant: 30.0),
        ])
        
        var txtfield = ""
        if myUnDesired.count > 1 {
            for i in 0...myUnDesired.count-2{
                txtfield += myUnDesired[i]
                txtfield += ","
            }
            txtfield += myUnDesired[myUnDesired.count-1]
        } else if myUnDesired.count == 1{
            txtfield += myUnDesired[0]
        }

        unDesiredIngs.text = txtfield
        otherRow.addArrangedSubview(unDesiredIngs)
        NSLayoutConstraint.activate([
            unDesiredIngs.widthAnchor.constraint(equalToConstant: 300.0),
            unDesiredIngs.heightAnchor.constraint(equalToConstant: 30.0),
        ])
        
        let unDesiredRow = UIStackView()
        // add it to the vertical stack view
        verticalStackView.addArrangedSubview(unDesiredRow)
        unDesiredRow.addArrangedSubview(unDesiredlb)
        unDesiredRow.setCustomSpacing(5, after: unDesiredlb)
        NSLayoutConstraint.activate([
            unDesiredlb.widthAnchor.constraint(equalTo: view.widthAnchor, multiplier: 0.95),
            unDesiredlb.heightAnchor.constraint(equalToConstant: 40.0),
        ])
//        verticalStackView.addArrangedSubview(unDesiredlb)
//        verticalStackView.addArrangedSubview(unDesiredIngs)
//        NSLayoutConstraint.activate([
//            unDesiredlb.widthAnchor.constraint(equalTo: view.widthAnchor, multiplier: 0.95),
//            unDesiredlb.heightAnchor.constraint(equalToConstant: 45.0),
//            unDesiredIngs.widthAnchor.constraint(equalTo: view.widthAnchor, multiplier: 0.95),
//            unDesiredIngs.heightAnchor.constraint(equalToConstant: 40.0),
//        ])
        
        // finally, let's set our constraints
        // respect safe-area
        let safeG = view.safeAreaLayoutGuide
        NSLayoutConstraint.activate([
            // constrain label
            //  50-pts from top
            //  80% of the width
            pageTitle.topAnchor.constraint(equalTo: safeG.topAnchor, constant: 5.0),
            pageTitle.widthAnchor.constraint(equalTo: safeG.widthAnchor, multiplier: 0.75),
            pageTitle.heightAnchor.constraint(equalToConstant: 30.0),
            save_pf_bt.topAnchor.constraint(equalTo: safeG.topAnchor,constant:5.0),
            save_pf_bt.leftAnchor.constraint(equalTo: pageTitle.rightAnchor,constant: 10.0),
            save_pf_bt.widthAnchor.constraint(equalTo: safeG.widthAnchor,multiplier: 0.2),
            save_pf_bt.heightAnchor.constraint(equalToConstant: 30.0),
            // constrain label
            //  50-pts from top
            //  80% of the width
            //  centered horizontally
            warning.topAnchor.constraint(equalTo: pageTitle.bottomAnchor, constant: 15.0),
            warning.widthAnchor.constraint(equalTo: safeG.widthAnchor, multiplier: 0.95),
            warning.centerXAnchor.constraint(equalTo: safeG.centerXAnchor),
            // constrain scrollView
            //  10-pts from bottom of label
            //  Leading and Trailing to safe-area with 10-pts "padding"
            //  Bottom to safe-area with 50-pts "padding"
            scrollView.topAnchor.constraint(equalTo: warning.bottomAnchor, constant: 20.0),
            scrollView.leadingAnchor.constraint(equalTo: safeG.leadingAnchor, constant: 5.0),
            scrollView.trailingAnchor.constraint(equalTo: safeG.trailingAnchor, constant: -5.0),
            scrollView.bottomAnchor.constraint(equalTo: safeG.bottomAnchor, constant: -80.0),
            
            // constrain vertical stack view to scrollView Content Layout Guide
            //  8-pts all around (so we have a little "padding")
            verticalStackView.topAnchor.constraint(equalTo: scrollView.contentLayoutGuide.topAnchor, constant: 5.0),
            verticalStackView.leadingAnchor.constraint(equalTo: scrollView.contentLayoutGuide.leadingAnchor, constant: 5.0),
            verticalStackView.trailingAnchor.constraint(equalTo: scrollView.contentLayoutGuide.trailingAnchor, constant: -5.0),
            verticalStackView.bottomAnchor.constraint(equalTo: scrollView.contentLayoutGuide.bottomAnchor, constant: -5.0),
            
        ])
        //method call
        navi()
    }
    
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
    
    @objc func h1(sender : UIButton){
        let vc = UserAccountInfo()
        save_info()
//        for i in 0..<allergens.count{
//            if sgControl[i].selectedSegmentIndex == 0{
//                myAvoid.insert(allergens[i][0])
//            } else if sgControl[i].selectedSegmentIndex == 1{
//                myLimit.insert(allergens[i][0])
//            }
//        }
//        if var dt = UserDefaults.standard.dictionary(forKey: "UserDB"){
//            dt[user.name]=[[user.email, user.password], myAvoid, myLimit]
//            UserDefaults.standard.setValue(dt, forKey: "UserDB")
//        } else {
//            let dt = [user.name:[[user.email, user.password],myAvoid, myLimit]]
//            UserDefaults.standard.setValue(dt, forKey: "UserDB")
//        }
//        print(user.name,user.email,myAvoid,myLimit)
        vc.user = self.user
        vc.modalPresentationStyle = .fullScreen
        self.present(vc, animated: true)
    }
    
    private func save_info(){
        let set1 = Set(myAvoid)
        let set2 = Set(myLimit)
        print(myAvoid)
        print(myLimit)
        if let txt = unDesiredIngs.text {
            myUnDesired = txt.lowercased().components(separatedBy: CharacterSet(charactersIn: ",:().[]{};"))
            print(myUnDesired)
        }
//        for i in 0..<allergens.count{
//            if sgControl[i].selectedSegmentIndex == 0{
//                set1.insert(allergens[i][0])
//                set2.remove(allergens[i][0])
//            } else if sgControl[i].selectedSegmentIndex == 1{
//                set2.insert(allergens[i][0])
//                set1.remove(allergens[i][0])
//            } else{
//                set1.remove(allergens[i][0])
//                set2.remove(allergens[i][0])
//            }
//        }
        if var dt = UserDefaults.standard.dictionary(forKey: "UserDB"){
            dt[user.name]=[[user.email, user.password], Array(set1), Array(set2), myUnDesired]
            UserDefaults.standard.setValue(dt, forKey: "UserDB")
        } else {
            let dt = [user.name:[[user.email, user.password],Array(set1), Array(set2), myUnDesired]]
            UserDefaults.standard.setValue(dt, forKey: "UserDB")
        }
    }
    
    func textFieldShouldReturn(_ textField: UITextField) -> Bool {
        textField.resignFirstResponder()
        return true
    }
    
    let save_pf_bt : UIButton = {
        let bt = UIButton()
        bt.setTitle("Save", for: .normal)
        bt.backgroundColor = UIColor.systemGreen
        bt.layer.cornerRadius = 10
        bt.layer.masksToBounds = true
        bt.addTarget(self, action: #selector(h1(sender: )), for: .touchUpInside)
        return bt
    }()
    
    @objc func Shellfish(sender: UIButton!) {
        save_info()
        let vc = ShellFishVC()
        vc.user = self.user
        vc.modalPresentationStyle = .fullScreen
        self.present(vc, animated: true)
    }
    
    @objc func TreeNut(sender: UIButton!) {
        save_info()
        let vc = TreenutVC()
        vc.user = self.user
        vc.modalPresentationStyle = .fullScreen
        self.present(vc, animated: true)
    }
    
    @objc func Additive(sender: UIButton!) {
        save_info()
        let vc = AdditiveVC()
        vc.user = self.user
        vc.modalPresentationStyle = .fullScreen
        self.present(vc, animated: true)
    }
    
    @objc func Seed(sender: UIButton!) {
        save_info()
        let vc = SeedVC()
        vc.user = self.user
        vc.modalPresentationStyle = .fullScreen
        self.present(vc, animated: true)
    }
    
    @objc func Meat(sender: UIButton!) {
        save_info()
        let vc = MeatVC()
        vc.user = self.user
        vc.modalPresentationStyle = .fullScreen
        self.present(vc, animated: true)
    }
    
    @objc func Fruit(sender: UIButton!) {
        save_info()
        let vc = FruitVC()
        vc.user = self.user
        vc.modalPresentationStyle = .fullScreen
        self.present(vc, animated: true)
    }
    
    @objc func segmentControl(_ sender: UISegmentedControl) {
        var set1 = Set(myAvoid)
        var set2 = Set(myLimit)
        switch (sender.selectedSegmentIndex) {
        case 0:
            for element in subCategory[sender.tag]{
                set1.insert(element)
                set2.remove(element)
            }
            myAvoid = Array(set1)
            myLimit = Array(set2)
            break
        case 1:
            for element in subCategory[sender.tag]{
                set1.remove(element)
                set2.insert(element)
            }
            myAvoid = Array(set1)
            myLimit = Array(set2)
            break
        case 2:
            for element in subCategory[sender.tag]{
                set1.remove(element)
                set2.remove(element)
            }
            myAvoid = Array(set1)
            myLimit = Array(set2)
            break
        default:
            break
        }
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
