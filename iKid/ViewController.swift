//
//  ViewController.swift
//  iKid
//
//  Created by Nam Tran on 2/26/26.
//

import UIKit

class ViewController: UIViewController {

    override func viewDidLoad() {
        super.viewDidLoad()
        // Do any additional setup after loading the view.
    }
    @IBAction func dadButtonTapped(_ sender: UIButton) {
            performSegue(withIdentifier: "showDadJokes", sender: nil)
        }

        @IBAction func punButtonTapped(_ sender: UIButton) {
            performSegue(withIdentifier: "showPunJokes", sender: nil)
        }

        @IBAction func goodButtonTapped(_ sender: UIButton) {
            performSegue(withIdentifier: "showGoodJokes", sender: nil)
        }

}

