//
//  PersonViewController.swift
//  TabBarHomework
//
//  Created by Kanat Khairushin on 26.11.2025.
//

import UIKit

class PersonViewController: UIViewController {

    @IBOutlet weak var name: UILabel!
    
    @IBOutlet weak var surname: UILabel!
    
    @IBOutlet weak var phone: UILabel!
    
    @IBOutlet weak var nameType: UITextField!
    
    @IBOutlet weak var surnameType: UITextField!
    
    @IBOutlet weak var phoneType: UITextField!
    var person = Person(name: "", surname: "", phoneNumber: "")
    var index = 0
    
    var arrayPerson: [Person] = []
    
    override func viewDidLoad() {
        super.viewDidLoad()
        nameType.text = person.name
        surnameType.text = person.surname
        phoneType.text = person.phoneNumber
        // Do any additional setup after loading the view.
    }
    

    @IBAction func changeButton(_ sender: Any) {
        let personName = nameType.text!
        let personSurname = surnameType.text!
        let personPhone = phoneType.text!
        
        
        let newPerson = Person(name: personName, surname: personSurname, phoneNumber: personPhone)
        arrayPerson[index] = newPerson
        do {
            let encodedata = try JSONEncoder().encode(arrayPerson)
            
            UserDefaults.standard.set(encodedata, forKey: "personItemArray")
            
        }
        catch {
            print("enable to code \(error)")
        }
        
        nameType.text = " "
        surnameType.text = " "
        phoneType.text = " "
        
    }

        
    }
    /*
    // MARK: - Navigation

    // In a storyboard-based application, you will often want to do a little preparation before navigation
    override func prepare(for segue: UIStoryboardSegue, sender: Any?) {
        // Get the new view controller using segue.destination.
        // Pass the selected object to the new view controller.
    }
    */


