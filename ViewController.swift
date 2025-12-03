//
//  ViewController.swift
//  TabBarHomework
//
//  Created by Kanat Khairushin on 22.11.2025.
//

import UIKit

class ViewController: UIViewController {
    
    
    @IBOutlet weak var name: UILabel!
    
    @IBOutlet weak var surname: UILabel!
    
    @IBOutlet weak var phone: UILabel!
    
    
    @IBOutlet weak var nameType: UITextField!
    
    @IBOutlet weak var surnameType: UITextField!
    
    @IBOutlet weak var phoneType: UITextField!
    override func viewDidLoad() {
        super.viewDidLoad()
        
        // Do any additional setup after loading the view.
    }
    
    @IBAction func addPerson(_ sender: Any) {
        let personName = nameType.text!
        let personSurname = surnameType.text!
        let personPhone = phoneType.text!
        
        
        let newPerson = Person(name: personName, surname: personSurname, phoneNumber: personPhone)
        
        do{
            if let data = UserDefaults.standard.data(forKey: "personItemArray"){
                var array = try JSONDecoder().decode([Person].self, from: data)
                array.append(newPerson)
                let encodedata = try JSONEncoder().encode(array)
                UserDefaults.standard.set(encodedata, forKey: "personItemArray")
            }else{
                let encodedata = try JSONEncoder().encode([newPerson])
                UserDefaults.standard.set(encodedata, forKey: "personItemArray")
            }
            
        }catch{
            print("unable to encode\(error)")
        }
        
        nameType.text = " "
        surnameType.text = " "
        phoneType.text = " "
    }
    
}
