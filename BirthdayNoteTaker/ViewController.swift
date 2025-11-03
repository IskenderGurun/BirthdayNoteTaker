//
//  ViewController.swift
//  BirthdayNoteTaker
//
//  Created by PC on 3.11.2025.
//

import UIKit

class ViewController: UIViewController {

    @IBOutlet weak var userName: UITextField!
    @IBOutlet weak var userBirthday: UITextField!
    @IBOutlet weak var infoName: UILabel!
    @IBOutlet weak var infoBirthday: UILabel!
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        let storedName = UserDefaults.standard.object(forKey: "username")
        let storedBirthday = UserDefaults.standard.object(forKey: "userbirthday")
        
        if let myName = storedName as? String {
            infoName.text = "Name: \(myName)"
        }
        
        if let myBirthday = storedBirthday as? String {
            infoBirthday.text = "Birthday: \(myBirthday)"
        }
        
    }

    @IBAction func buttonSave(_ sender: Any) {
        
        UserDefaults.standard.set(userName.text!, forKey: "username")
        UserDefaults.standard.set(userBirthday.text!, forKey: "userbirthday")

        
        let username = userName.text ?? ""
        let userbirthday = userBirthday.text ?? ""
        
        infoName.text = "Name: \(username)"
        infoBirthday.text = "Birthday: \(userbirthday)"
    }
    
    @IBAction func buttonDelete(_ sender: Any) {
        infoName.text = "Name: "
        UserDefaults.standard.removeObject(forKey: "username")
        infoBirthday.text = "Birthday: "
        UserDefaults.standard.removeObject(forKey: "userbirthday")
    }
}


 
