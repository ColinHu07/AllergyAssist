//
//  File.swift
//  Allergy Without StoryBoard
//
//  Created by Owen Hu on 2/12/23.
//

import UIKit
class File: UIViewController {
    
    let scrollView = UIScrollView()
    
    override func viewDidLoad() {
        super.viewDidLoad()
        // Do any additional setup after loading the view.
        view.backgroundColor = UIColor.systemBackground
        
        // create a vertical stack view to hold the rows of buttons
        let verticalStackView = UIStackView()
        verticalStackView.axis = .vertical
        
        // we're going to use auto-layout
        scrollView.translatesAutoresizingMaskIntoConstraints = false
        verticalStackView.translatesAutoresizingMaskIntoConstraints = false
        
        // add Scrollview to view
        self.view.addSubview(scrollView)
        
        // add stack view to scrollView
        scrollView.addSubview(verticalStackView)
        
        for i in 0..<allergens.count{
            // add row
            let row = UIStackView()
            // add it to the vertical stack view
            verticalStackView.addArrangedSubview(row)
            verticalStackView.setCustomSpacing(15, after: row)
            let lb = UILabel()
            lb.font = UIFont.boldSystemFont(ofSize: 20)
            lb.backgroundColor = UIColor.systemBackground
            lb.textColor = UIColor.black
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
                bt0.addTarget(self, action: #selector(shellfishDetail), for: .touchUpInside)
            }
            row.addArrangedSubview(bt0)
            row.setCustomSpacing(5, after: bt0)
            NSLayoutConstraint.activate([
                bt0.widthAnchor.constraint(equalToConstant: 30.0),
                bt0.heightAnchor.constraint(equalToConstant: 30.0),
            ])
            
            let bt1 = UIButton()
            bt1.setTitle("Avoid", for: .normal)
            bt1.layer.borderWidth = 1
            bt1.setTitleColor(.blue, for: .normal)
            bt1.addTarget(self, action: #selector(shellfishDetail), for: .touchUpInside)
            row.addArrangedSubview(bt1)
            NSLayoutConstraint.activate([
                bt1.widthAnchor.constraint(equalToConstant: 80.0),
                bt1.heightAnchor.constraint(equalToConstant: 30.0),
            ])
            
            let bt2 = UIButton()
            bt2.setTitle("Limit this", for: .normal)
            bt2.layer.borderWidth = 1
            bt2.setTitleColor(.blue, for: .normal)
            bt2.addTarget(self, action: #selector(shellfishDetail), for: .touchUpInside)
            row.addArrangedSubview(bt2)
            NSLayoutConstraint.activate([
                bt2.widthAnchor.constraint(equalToConstant: 80.0),
                bt2.heightAnchor.constraint(equalToConstant: 30.0),
            ])
            
            let bt3 = UIButton()
            bt3.setTitle("Can eat", for: .normal)
            bt3.layer.borderWidth = 1
            bt3.setTitleColor(.blue, for: .normal)
            bt3.addTarget(self, action: #selector(shellfishDetail), for: .touchUpInside)
            row.addArrangedSubview(bt3)
            NSLayoutConstraint.activate([
                bt3.widthAnchor.constraint(equalToConstant: 80.0),
                bt3.heightAnchor.constraint(equalToConstant: 30.0),
            ])
        }
        
        // finally, let's set our constraints
        // respect safe-area
        let safeG = view.safeAreaLayoutGuide
        NSLayoutConstraint.activate([
            // constrain label
            //  50-pts from top
            //  80% of the width
            pageTitle.topAnchor.constraint(equalTo: safeG.topAnchor, constant: 0.0),
            pageTitle.widthAnchor.constraint(equalTo: safeG.widthAnchor, multiplier: 0.5),
            pageTitle.leftAnchor.constraint(equalTo: safeG.leftAnchor, constant: 10.0),
            // constrain label
            //  50-pts from top
            //  80% of the width
            //  centered horizontally
            warning.topAnchor.constraint(equalTo: pageTitle.bottomAnchor, constant: 5.0),
            warning.widthAnchor.constraint(equalTo: safeG.widthAnchor, multiplier: 0.95),
            warning.centerXAnchor.constraint(equalTo: safeG.centerXAnchor),
            // constrain scrollView
            //  10-pts from bottom of label
            //  Leading and Trailing to safe-area with 10-pts "padding"
            //  Bottom to safe-area with 50-pts "padding"
            scrollView.topAnchor.constraint(equalTo: warning.bottomAnchor, constant: 10.0),
            scrollView.leadingAnchor.constraint(equalTo: safeG.leadingAnchor, constant: 5.0),
            scrollView.trailingAnchor.constraint(equalTo: safeG.trailingAnchor, constant: -5.0),
            scrollView.bottomAnchor.constraint(equalTo: safeG.bottomAnchor, constant: -75.0),
            
            // constrain vertical stack view to scrollView Content Layout Guide
            //  8-pts all around (so we have a little "padding")
            verticalStackView.topAnchor.constraint(equalTo: scrollView.contentLayoutGuide.topAnchor, constant: 5.0),
            verticalStackView.leadingAnchor.constraint(equalTo: scrollView.contentLayoutGuide.leadingAnchor, constant: 5.0),
            verticalStackView.trailingAnchor.constraint(equalTo: scrollView.contentLayoutGuide.trailingAnchor, constant: -5.0),
            verticalStackView.bottomAnchor.constraint(equalTo: scrollView.contentLayoutGuide.bottomAnchor, constant: -5.0),
            
        ])
    }
    
    //method declaration
    private func edit_pf(){
        edit_pf_bt.frame = CGRect(x: 250, y: 55, width: 50, height: 30)
        edit_pf_bt.layer.cornerRadius = 10
        edit_pf_bt.layer.masksToBounds = true
        edit_pf_bt.addTarget(self, action: #selector(h1(sender: )), for: .touchUpInside)
        view.addSubview(edit_pf_bt)
    }
    
    private func save_pf(){
        save_pf_bt.frame = CGRect(x: 330, y: 55, width: 50, height: 30)
        save_pf_bt.layer.cornerRadius = 10
        save_pf_bt.layer.masksToBounds = true
        save_pf_bt.addTarget(self, action: #selector(h1(sender: )), for: .touchUpInside)
        view.addSubview(save_pf_bt)
    }
    
    private func navi(){
        home_bt.frame = CGRect(x: 30, y: 750, width: 100, height: 30)
        home_bt.addTarget(self, action: #selector(h1(sender: )), for: .touchUpInside)
        view.addSubview(home_bt)
        scan_bt.frame = CGRect(x: 150, y: 750, width: 100, height: 30)
        scan_bt.addTarget(self, action: #selector(h1(sender: )), for: .touchUpInside)
        view.addSubview(scan_bt)
        setting_bt.frame = CGRect(x: 270, y: 750, width: 100, height: 30)
        setting_bt.addTarget(self, action: #selector(h1(sender: )), for: .touchUpInside)
        view.addSubview(setting_bt)
    }
    
    @objc func h1(sender : UIButton){
        let vc = Main_VC()
        vc.modalPresentationStyle = .fullScreen
        self.present(vc, animated: true)
    }
    
    let edit_pf_bt : UIButton = {
        let bt = UIButton()
        bt.setTitle("Edit", for: .normal)
        bt.backgroundColor = UIColor.systemBlue
        return bt
    }()
    
    let save_pf_bt : UIButton = {
        let bt = UIButton()
        bt.setTitle("Save", for: .normal)
        bt.backgroundColor = UIColor.systemBlue
        return bt
    }()
    
    let home_bt : UIButton = {
        let bt = UIButton()
        bt.setTitle("Home", for: .normal)
        bt.backgroundColor = UIColor.systemGray
        return bt
    }()
    
    let scan_bt : UIButton = {
        let bt = UIButton()
        bt.setTitle("Scan", for: .normal)
        bt.backgroundColor = UIColor.systemGray
        return bt
    }()
    
    let setting_bt : UIButton = {
        let bt = UIButton()
        bt.setTitle("Setting", for: .normal)
        bt.backgroundColor = UIColor.systemGray
        return bt
    }()
    
    @objc func shellfishDetail(sender: UIButton!) {
        warning.text = sender.title(for: .normal)
    }
    @objc func segmentControl(_ segmentedControl: UISegmentedControl) {
        switch (segmentedControl.selectedSegmentIndex) {
        case 0:
            break
        case 1:
            break
        case 2:
            break
        default:
            break
        }
    }
}

