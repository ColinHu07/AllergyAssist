//
//  ScanBarcode.swift
//  Allergy Without StoryBoard
//
//  Created by Owen Hu on 3/5/23.
//

import UIKit
import Vision
import AVFoundation

protocol BarcodeScannerDelegate{
   func didScanBarcode(_ barcodeValue: String)
}

class Product : Codable {
    let gtin_upc : String
    let Ingredients : String
    
    init(gtin_upc : String, Ingredients : String) {
        self.gtin_upc = gtin_upc
        self.Ingredients = Ingredients
    }
}

class BarcodeScanner: UIViewController, AVCaptureMetadataOutputObjectsDelegate {
    // declaration of capture Session
    var captureSession : AVCaptureSession!
    var previewLayer : AVCaptureVideoPreviewLayer!
    
    var barcodeScannerDelegate: BarcodeScannerDelegate?
    // setup camera session
    
    public func setup() {
        view.backgroundColor = UIColor.systemBlue
        // object or instance of AVCaptureSession
        captureSession = AVCaptureSession()
        guard let videoCaptureDevice = AVCaptureDevice.default(for: .video) else {return}
        let videoInput : AVCaptureDeviceInput
        
        do {
            
            videoInput = try AVCaptureDeviceInput(device: videoCaptureDevice)
        }catch{
            print(error.localizedDescription)
            return
        }
        
        if (captureSession.canAddInput(videoInput)) {
            captureSession.addInput(videoInput)
        }else{
            // add another method to alert program to stop ..... laters
            capture_failed()
            return
        }
        
        let metadataOutput = AVCaptureMetadataOutput()
        
        if (captureSession.canAddOutput(metadataOutput)) {
            captureSession.addOutput(metadataOutput)
            
            metadataOutput.setMetadataObjectsDelegate(self, queue: DispatchQueue.main)
            metadataOutput.metadataObjectTypes = [.ean8, .ean13, .pdf417]
            // EAN-8, EAN-13 are symbology
            // Encryption and Decryption process (Encode and Decode) enigma
        }else{
            // add another method to alert program to stop ... laters
            capture_failed()
            return
        }
        
        previewLayer = AVCaptureVideoPreviewLayer(session: captureSession)
        previewLayer.frame = view.layer.bounds
        previewLayer.videoGravity = .resizeAspectFill
        view.layer.addSublayer(previewLayer)

        captureSession.startRunning()
    }
    
    func capture_failed() {
        let alert = UIAlertController(title: "Not Available...", message: "Check The Device", preferredStyle: .alert)
        alert.addAction(UIAlertAction(title: "OK", style: .default))
        present(alert, animated: true)
        captureSession = nil
    }
    
    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        if (captureSession?.isRunning == false) {
            captureSession.startRunning()
        }
    }
    
    override func viewWillDisappear(_ animated: Bool) {
        super.viewWillDisappear(animated)
        if (captureSession?.isRunning == true) {
            captureSession.stopRunning();
        }
    }
    
    // protocol method
    public func metadataOutput(_ output: AVCaptureMetadataOutput, didOutput metadataObjects: [AVMetadataObject], from connection: AVCaptureConnection) {
        captureSession.stopRunning()
        if let metadataObject = metadataObjects.first {
            guard let readableObject = metadataObject as? AVMetadataMachineReadableCodeObject else {return}
            guard let stringValue = readableObject.stringValue else {return}
            AudioServicesPlaySystemSound(SystemSoundID(kSystemSoundID_Vibrate))

            if let delegate = barcodeScannerDelegate {
               delegate.didScanBarcode(stringValue)
            }
        }
        
        self.dismiss(animated: true)
    }
    
    override var prefersStatusBarHidden: Bool {
        return true
    }
    override var supportedInterfaceOrientations: UIInterfaceOrientationMask {
        return .portrait
    }
    
    override func viewDidLoad() {
        super.viewDidLoad()
        // Do any additional setup after loading the view.
        setup()
    }
}

class ScanBarcode : UIViewController, UIPickerViewDelegate, UIPickerViewDataSource, BarcodeScannerDelegate{
    func didScanBarcode(_ barcodeValue: String) {
        DispatchQueue.main.async {
            self.codeDisplay.text = barcodeValue
            let gtin_upc = String(Int(barcodeValue)!)
            let text: String? = self.json_reader(file_name: "products", upc: gtin_upc)
            if text != "No Record"{
                self.IngredientList.textColor = UIColor.black
                self.IngredientList.text = text
                self.warning.text = ""
            } else {
                let confirmAlert = UIAlertController(title: "Warning", message: "Can't find this barcode in current database. Please use ScanLabel function!", preferredStyle: .alert)
                let confirmAction = UIAlertAction(title: "Confirm", style: .default) { (_) in
                    let vc = ScanLabel()
                    vc.modalPresentationStyle = .fullScreen
                    self.present(vc, animated : true)
                }
                let cancelAction = UIAlertAction(title: "Cancel", style: .cancel, handler: nil)
                confirmAlert.addAction(confirmAction)
                confirmAlert.addAction(cancelAction)
                self.present(confirmAlert, animated: true, completion: nil)
                self.IngredientList.textColor = UIColor.systemRed
                self.warning.text = "Can't find this barcode in current database. Please use ScanLabel function!"
                self.IngredientList.text = ""
            }
        }
    }

    var barcodeScannerDelegate: BarcodeScannerDelegate?
        
    lazy var dict = UserDefaults.standard.dictionary(forKey: "UserDB")
    var dataArray:[String] = []
    let code:String = ""
    var user = User(email: "", name: "", password: "", race: Race.Asian)
    var myAvoid:[String] = []
    var myLimit:[String] = []
    var myUnDesired:[String] = []
    let scrollView = UIScrollView()
    let myPickerView = UIPickerView()
    let wordCollection = ["Shellfish": ["shellfish","shellfishes"],
                          "Egg":["egg","eggs"],
                          "Peanut":["peanut","peanuts"],
                          "Tree Nut":["treenut","treenuts","tree nut","tree nuts"],
                          "Dairy":["dairy","dairies","milk","milks","yogurt","yogurts", "cheese","cheeses"],
                          "Fish":["fish","fishes"],
                          "Sesame":["sesame","sesames"],
                          "Soybean":["soybean","soybeans","soy"],
                          "Wheat":["wheat","wheats"],
                          "Additive":["additive","additives"],
                          "Seed":["seed","seeds"],
                          "Meat":["meat","meats"],
                          "Fruit":["fruit","fruits"],
                          "Crustaceans":["crustacean","crustaceans"],"Mollusks":["mollusk","mollusks"],
                          "Almond":["almond","almonds"],"Beech nut":["beech nut","beechnut","beech nuts","beechnuts"],"Brazil nut":["brazil nut","brazil nuts"],"Butternut":["butternut","butternuts"],"Bush":["bush","bushes"],"Cashew":["cashew","cashews"],"Chestnut":["chestnut","chestnuts"],"Chinquapin":["chinquapin","chinquapins"],"Coconut":["coconut","coconuts"],"Filbert":["filbert","filberts"],"Ginkgo":["ginkgoes","ginkgos","gingkos","gingkoes","ginkgo","ginkgo nut","ginkgo nuts"],"Hazelnut":["hazelnut","hazelnuts"],"Hickory":["hickory nut","hickory nuts","hickory"],"Macadamia nut":["macadamia nut","macadamia nuts","macadamia","macadamias"],"Pecan":["pecan","pecans"],"Pili nut":["pili nut","pili nuts","pilis","pili"],"Pine nut":["pine nut","pine nuts"],"Pinon nut":["pinon nut","pinon nuts"],"Pistachio":["pistachio","pistachios"],"Shea nut":["shea nut","shea nuts"],"Walnut":["walnut","walnuts"],
                          "Monosodium glutamate":["monosodium glutamate","msg","msgs"],"Yellow Dye #5":["yellow dye #5","yellow dye number 5","fd&c yellow 5"],"FD&C Blue No. 2":["fd&c blue no. 2","fd&c blue number 2"],"Food preservative":["food preservative","food preservatives"],"Aspartame":["aspartame","aspartames"],"Sucrose":["sucrose","sucroses"], "Artificial sweetener":["artificial sweetener","artificial sweeteners"],"Caffeine":["caffeine","caffeines"],
                          "Sesame seed":["sesame seed","sesame seeds","sesame","sesames"],"Sunflower seed":["sunflower seed","sunflower seeds"],"Cocoa":["cocoa","cocoas"],"Quinoa":["quinoa","quinoas"],
                          "Beaf":["beef","beefs"],"Poultry":["poultry","poultries","chicken","chickens","turkey","turkeys"],"Lamb":["lamb","lambs"],"Duck":["duck","ducks","goose","geese"],"Goat":["goat","goats","sheep"],
                          "Apple":["apple","apples"],"Peach":["peach","peaches"],"Kiwi":["kiwi","kiwis"],"Acerola":["acerola","acerolas"],"Apricot":["apricot","apricots"],"Banana":["banana","bananas"], "Cherry":["cherry","cherries"],"Date":["date","dates"],"Fig":["fig","figs"],"Grape":["grape","grapes"],"Lychee":["lychee","lychees","lytchis"],"Mango":["mango","mangos"],"Melon":["melon","melons"],"Orange":["orange","oranges"],"Pear":["pear","pears"],"Persimmon":["persimmon","persimmons"],"Pineapple":["pineapple","pineapples"],"Pomegranate":["pomegranate","pomegranates"],"Prune":["prune","prunes"],"Strawberry":["strawberry","strawberries"],"Tomato":["tomato","tomatoes"],"Celery":["celery","celeries"],"Asparagus":["asparagus","asparagus","asparaguses"],"Avocado":["avocado","avocados"],"Bell pepper":["bell pepper","bell peppers"],"Cabbage":["cabbage","cabbages"],"Carrot":["carrot","carrots"],"Lettuce":["lettuce","lettuces"],"Potato":["potato","potatoes"],"Pumpkin":["pumpkin","pumpkins"],"Turnip":["turnip","turnips"],"Zucchini":["zucchini","zucchinis"]
    ]
    let check_bt : UIButton = {
        let check_bt = UIButton()
        check_bt.setTitle("Check", for: .normal)
        check_bt.titleLabel?.font = UIFont.boldSystemFont(ofSize: 20)
        check_bt.backgroundColor = UIColor.systemGreen
        check_bt.layer.cornerRadius = 10
        check_bt.addTarget(self, action: #selector(h1(sender: )), for: .touchUpInside)
        return check_bt
    }()
    private let AllergyAssist: UILabel = {
        let allergyAssist = UILabel()
        allergyAssist.numberOfLines = 0
        allergyAssist.textAlignment = .center
        allergyAssist.font = UIFont.boldSystemFont(ofSize: 25)
        allergyAssist.text = "Allergy Assist"
        return allergyAssist
    }()
    
    private let ChooseUser: UILabel = {
        let chooseUser = UILabel()
        chooseUser.numberOfLines = 2
        chooseUser.textAlignment = .center
        chooseUser.font = UIFont.boldSystemFont(ofSize: 12)
        chooseUser.text = "Choose User To Scan"
        return chooseUser
    }()
    
    private let LB_Avoid: UILabel = {
        let lb = UILabel()
        lb.textAlignment = .center
        lb.backgroundColor = UIColor.yellow
        lb.text = "Avoid"
        return lb
    }()
    
    private let LB_Limit: UILabel = {
        let lb = UILabel()
        lb.textAlignment = .center
        lb.backgroundColor = UIColor.cyan
        lb.text = "Limit"
        return lb
    }()
    
    private let warning: UITextView = {
        let warning = UITextView()
        warning.textColor = UIColor.red
        warning.font = UIFont.boldSystemFont(ofSize: 12)
        warning.text = ""
        warning.isEditable = false
        warning.isUserInteractionEnabled = true
//        warning.backgroundColor = UIColor.systemYellow
        warning.layer.borderWidth = 1
        warning.layer.borderColor = UIColor.black.cgColor
        return warning
    }()
    
    private let codeDisplay: UITextView = {
        let codeDisplay = UITextView()
        codeDisplay.textColor = UIColor.black
        codeDisplay.font = UIFont.boldSystemFont(ofSize: 15)
        codeDisplay.text = ""
        codeDisplay.isEditable = false
        codeDisplay.isUserInteractionEnabled = true
        codeDisplay.backgroundColor = UIColor.white
        codeDisplay.layer.borderWidth = 1
        return codeDisplay
    }()
    
    private let IngredientList: UITextView = {
        let iList = UITextView()
        iList.textColor = UIColor.black
        iList.font = UIFont.boldSystemFont(ofSize: 12)
        iList.text = ""
        iList.isEditable = false
        iList.isUserInteractionEnabled = true
        iList.backgroundColor = UIColor.white
        iList.layer.borderWidth = 1
        iList.layer.borderColor = UIColor.black.cgColor
        return iList
     }()
    
    private let ScanAnItem: UILabel = {
        let SAI = UILabel()
        SAI.numberOfLines = 2
        SAI.textAlignment = .center
        SAI.font = UIFont.boldSystemFont(ofSize: 12)
        SAI.text = "Scan an item barcode to see if it is safe for you to eat"
        return SAI
     }()
    
    private let PhotoIcon: UIImageView = {
        let photoIcon = UIImageView()
        photoIcon.image = UIImage(named: "PhotoIcon")
        photoIcon.contentMode = .scaleAspectFit
        return photoIcon
    }()
    
    let camera_button : UIButton = {
        let bt = UIButton()
        bt.setTitle("Scan Barcode", for: .normal)
        bt.titleLabel?.font = UIFont.boldSystemFont(ofSize: 20)
        bt.backgroundColor = UIColor.systemGreen
        bt.layer.cornerRadius = 10
        bt.addTarget(self, action: #selector(usingBarcodeScanner), for: .touchUpInside)
        return bt
    }()
    
    @objc func usingBarcodeScanner(){
        codeDisplay.text = ""
        IngredientList.text = ""
        warning.text = ""
        let vc = BarcodeScanner()
        vc.barcodeScannerDelegate = self
        self.present(vc, animated : true)
    }
    
    override func viewDidLoad(){
        super.viewDidLoad()
        view.backgroundColor = UIColor.systemBackground
        if dict?.count != nil{
            dataArray = Array(dict!.keys)
        }
        
        myPickerView.delegate = self // set the delegate to self if you want to implement UIPickerViewDelegate methods
        myPickerView.dataSource = self // set the dataSource to self if you want to implement UIPickerViewDataSource methods
//        view.addSubview(myPickerView)
        
        let verticalStackView = UIStackView()
        verticalStackView.axis = .vertical
        
        // we're going to use auto-layout
        AllergyAssist.translatesAutoresizingMaskIntoConstraints = false
        PhotoIcon.translatesAutoresizingMaskIntoConstraints = false
        ScanAnItem.translatesAutoresizingMaskIntoConstraints = false
        scrollView.translatesAutoresizingMaskIntoConstraints = false
        verticalStackView.translatesAutoresizingMaskIntoConstraints = false
        camera_button.translatesAutoresizingMaskIntoConstraints = false

        // add Scrollview to view
        view.addSubview(AllergyAssist)
        view.addSubview(PhotoIcon)
        view.addSubview(ScanAnItem)
        view.addSubview(camera_button)
        view.addSubview(scrollView)
        scrollView.addSubview(verticalStackView)
        verticalStackView.addArrangedSubview(codeDisplay)
        verticalStackView.setCustomSpacing(10, after: codeDisplay)
        NSLayoutConstraint.activate([
            codeDisplay.widthAnchor.constraint(equalTo: view.widthAnchor, multiplier: 0.9),
            codeDisplay.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            codeDisplay.heightAnchor.constraint(equalToConstant: 30.0),
        ])
        // add row
        let row = UIStackView()
        // add it to the vertical stack view
        verticalStackView.addArrangedSubview(row)
        verticalStackView.setCustomSpacing(5, after: row)
        row.addArrangedSubview(ChooseUser)
        row.setCustomSpacing(0, after: ChooseUser)
        NSLayoutConstraint.activate([
            ChooseUser.widthAnchor.constraint(equalTo: view.widthAnchor, multiplier: 0.3),
            ChooseUser.heightAnchor.constraint(equalToConstant: 50.0),
        ])
        row.addArrangedSubview(myPickerView)
        row.setCustomSpacing(5, after: myPickerView)
        NSLayoutConstraint.activate([
            myPickerView.widthAnchor.constraint(equalTo: view.widthAnchor, multiplier: 0.45),
            myPickerView.heightAnchor.constraint(equalToConstant: 50.0),
        ])
//        if dict?.count != nil && dict!.count < 2 {
        if dict?.count != nil {
            let row1 = UIStackView()
            // add it to the vertical stack view
            verticalStackView.addArrangedSubview(row1)
            verticalStackView.setCustomSpacing(5, after: row1)
            row1.addArrangedSubview(LB_Avoid)
            row1.setCustomSpacing(5, after: LB_Avoid)
            NSLayoutConstraint.activate([
                LB_Avoid.widthAnchor.constraint(equalTo: view.widthAnchor, multiplier: 0.2),
                LB_Avoid.heightAnchor.constraint(equalToConstant: 30.0),
            ])
            row1.addArrangedSubview(LB_Limit)
            row1.setCustomSpacing(5, after: LB_Limit)
            NSLayoutConstraint.activate([
                LB_Limit.widthAnchor.constraint(equalTo: view.widthAnchor, multiplier: 0.2),
                LB_Limit.heightAnchor.constraint(equalToConstant: 30.0),
            ])
            row1.addArrangedSubview(check_bt)
            row1.setCustomSpacing(0, after: check_bt)
            NSLayoutConstraint.activate([
                check_bt.widthAnchor.constraint(equalTo: view.widthAnchor, multiplier: 0.45),
//                check_bt.centerXAnchor.constraint(equalTo: view.centerXAnchor),
                check_bt.heightAnchor.constraint(equalToConstant: 30.0),
            ])
        }
        verticalStackView.addArrangedSubview(warning)
        verticalStackView.setCustomSpacing(10, after: warning)
        NSLayoutConstraint.activate([
            warning.widthAnchor.constraint(equalTo: view.widthAnchor, multiplier: 0.9),
            warning.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            warning.heightAnchor.constraint(equalToConstant: 100.0),
        ])
        verticalStackView.addArrangedSubview(IngredientList)
        NSLayoutConstraint.activate([
            IngredientList.widthAnchor.constraint(equalTo: view.widthAnchor, multiplier: 0.9),
            IngredientList.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            IngredientList.heightAnchor.constraint(equalToConstant: 250.0),
        ])
        
        let safeG = view.safeAreaLayoutGuide
        NSLayoutConstraint.activate([
            AllergyAssist.topAnchor.constraint(equalTo: safeG.topAnchor,constant:5.0),
            AllergyAssist.widthAnchor.constraint(equalTo: safeG.widthAnchor,multiplier: 0.75),
            AllergyAssist.heightAnchor.constraint(equalToConstant: 30.0),
            AllergyAssist.centerXAnchor.constraint(equalTo: safeG.centerXAnchor),
            PhotoIcon.topAnchor.constraint(equalTo: AllergyAssist.bottomAnchor,constant:5.0),
            PhotoIcon.leftAnchor.constraint(equalTo: safeG.leftAnchor,constant: 10.0),
            PhotoIcon.widthAnchor.constraint(equalTo: safeG.widthAnchor,multiplier: 0.075),
            PhotoIcon.heightAnchor.constraint(equalToConstant: 30.0),
            ScanAnItem.topAnchor.constraint(equalTo: AllergyAssist.bottomAnchor,constant:5.0),
            ScanAnItem.leftAnchor.constraint(equalTo: PhotoIcon.rightAnchor,constant: 5.0),
            ScanAnItem.widthAnchor.constraint(equalTo: safeG.widthAnchor,multiplier: 0.45),
            ScanAnItem.heightAnchor.constraint(equalToConstant: 30.0),
            camera_button.topAnchor.constraint(equalTo: AllergyAssist.bottomAnchor,constant:5.0),
            camera_button.leftAnchor.constraint(equalTo: ScanAnItem.rightAnchor,constant: 5.0),
            camera_button.widthAnchor.constraint(equalTo: safeG.widthAnchor,multiplier: 0.4),
            camera_button.heightAnchor.constraint(equalToConstant: 30.0),
            scrollView.topAnchor.constraint(equalTo: safeG.topAnchor, constant: 80.0),
            scrollView.leadingAnchor.constraint(equalTo: safeG.leadingAnchor, constant: 5.0),
            scrollView.trailingAnchor.constraint(equalTo: safeG.trailingAnchor, constant: -5.0),
            scrollView.bottomAnchor.constraint(equalTo: safeG.bottomAnchor, constant: -50.0),
            verticalStackView.topAnchor.constraint(equalTo: scrollView.contentLayoutGuide.topAnchor, constant: 5.0),
            verticalStackView.leadingAnchor.constraint(equalTo: scrollView.contentLayoutGuide.leadingAnchor, constant: 5.0),
            verticalStackView.trailingAnchor.constraint(equalTo: scrollView.contentLayoutGuide.trailingAnchor, constant: -5.0),
            verticalStackView.bottomAnchor.constraint(equalTo: scrollView.contentLayoutGuide.bottomAnchor, constant: -5.0),
        ])
        
//        recognizeText(image: image_view.image)
        navi()
    }
    
    @objc func h1(sender : UIButton){
        let username = dataArray[0]
        check(key: username)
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
    
    func numberOfComponents(in pickerView: UIPickerView) -> Int {
       return 1
    }
    func pickerView(_ pickerView: UIPickerView, numberOfRowsInComponent component: Int) -> Int {
        return dataArray.count
    }
    func pickerView(_ pickerView: UIPickerView, titleForRow row: Int, forComponent component: Int) -> String? {
        return dataArray[row]
    }
    func pickerView(_ pickerView: UIPickerView, didSelectRow row: Int, inComponent component: Int) {
        user.name = dataArray[row]
        check(key: user.name)
    }
    
    func json_reader(file_name : String, upc : String) -> String {
        let res = "No Record"
        guard let path = Bundle.main.path(forResource: file_name, ofType: "JSON") else {return "Wrong file path"}
        if path.isEmpty == false {
            let url = URL(fileURLWithPath: path)
            let data = try! Data(contentsOf: url)
            let json_data = try! JSONDecoder().decode([Product].self, from: data)
            if json_data.isEmpty == false {
                for item in json_data {
                    if (item.gtin_upc == upc) {
                        return item.Ingredients
                    }
                }
            }else{
                return res
            }
        }else{
            return res
        }
        return res
    }

    private func check(key : String){
        // Assuming the string you want to highlight is stored in the "text" property of the TaxiView class
        var wordsToHighlight:[String] = [] // Replace with the word you want to highlight
        var wordsToHighlight1:[String] = [] // Replace with the word you want to highlight
        if let arr = dict?[key] as? [[String]]{
            myAvoid = arr[1]
            myLimit = arr[2]
            myUnDesired = arr[3]
            var set1: Set<String> = []
            for item in myAvoid {
                let arr = wordCollection[item]! as [String]
                set1 = set1.union(Set(arr))
            }
            set1 = set1.union(Set(myUnDesired))
            var set2: Set<String> = []
            for item in myLimit {
                let arr = wordCollection[item]! as [String]
                set2 = set2.union(Set(arr))
            }
            
            let myCharSeparatedArray = IngredientList.text.components(separatedBy: CharacterSet(charactersIn: ",:().[]{};"))
            var words: [String] = []
            var wordsbyAnd: [String] = []
            for mySubString in myCharSeparatedArray {
                let myWordSeparatedArray = mySubString.components(separatedBy: "and")
                wordsbyAnd.append(contentsOf: myWordSeparatedArray)
            }
            for mySubString in wordsbyAnd {
                let myWordSeparatedArray = mySubString.components(separatedBy: "or")
                words.append(contentsOf: myWordSeparatedArray)
            }
            for item in words{
                let trimmedString = item.trimmingCharacters(in: .whitespaces)
//                print(trimmedString)
                if set1.contains(trimmedString.lowercased()){
                    wordsToHighlight.append(String(trimmedString))
                } else {
                    for wd in set1 {
                        if trimmedString.lowercased().contains(wd){
                            wordsToHighlight.append(String(trimmedString))
                        }
                    }
                }
                if set2.contains(trimmedString.lowercased()){
                    wordsToHighlight1.append(String(trimmedString))
                } else {
                    for wd in set2 {
                        if trimmedString.lowercased().contains(wd){
                            wordsToHighlight1.append(String(trimmedString))
                        }
                    }
                }
            }
//            let set2 = Set(wordsToHighlight)
            wordsToHighlight = Array(Set(wordsToHighlight))
            wordsToHighlight1 = Array(Set(wordsToHighlight1))
            if wordsToHighlight.count > 0 {
                warning.text = "This product contains " + wordsToHighlight.joined(separator: ", ") + ", " + wordsToHighlight1.joined(separator: ", ") + ". Please consult with your allergist."
            } else {
                warning.text = "No allergen found in the product for the selected user."
            }
        }
        
        // Create an attributed string with the original text
        let attributedString = NSMutableAttributedString(string: IngredientList.text)
        // Loop through all the words to match
        for word in wordsToHighlight {
            // Create a regular expression object
            let regex = try! NSRegularExpression(pattern: "\\b\(word)\\b", options: .caseInsensitive)
            
            // Find all matches of the regular expression in the text
            let matches = regex.matches(in: IngredientList.text, options: [], range: NSRange(location: 0, length: IngredientList.text.utf16.count))
            // Apply highlighting to each match
            for match in matches {
                let matchRange = match.range
                let nsRange = NSRange(location: matchRange.lowerBound, length: matchRange.upperBound - matchRange.lowerBound)
                attributedString.addAttribute(.backgroundColor, value: UIColor.yellow, range: nsRange)
            }
        }
        for word in wordsToHighlight1 {
            // Create a regular expression object
            let regex = try! NSRegularExpression(pattern: "\\b\(word)\\b", options: .caseInsensitive)
            
            // Find all matches of the regular expression in the text
            let matches = regex.matches(in: IngredientList.text, options: [], range: NSRange(location: 0, length: IngredientList.text.utf16.count))
            // Apply highlighting to each match
            for match in matches {
                let matchRange = match.range
                let nsRange = NSRange(location: matchRange.lowerBound, length: matchRange.upperBound - matchRange.lowerBound)
                attributedString.addAttribute(.backgroundColor, value: UIColor.cyan, range: nsRange)
            }
        }
        // Set the attributed text of the text view
        IngredientList.attributedText = attributedString
    }
}
