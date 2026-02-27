//
//  DadViewController.swift
//  iKid
//
//  Created by Nam Tran on 2/26/26.
//

import UIKit

class DadViewController: UIViewController {
    
    @IBOutlet weak var questionLabel: UILabel!
    @IBOutlet weak var punchlineLabel: UILabel!
    
    var jokes: [(question: String, punchline: String)] = [
        ("Why did the scarecow win an award?", "Because it was outstanding in the field."),
        ("I only know 25 letters in the alphabet", "I don't know Y.")
    ]
    
    var currentIndex = 0
    
    override func viewDidLoad() {
        super.viewDidLoad()
        showJoke()
    }
    
    @IBAction func nextTapped(_ sender: UIButton) {
        currentIndex = (currentIndex + 1) % jokes.count
        showJoke()
    }
    
    private func showJoke() {
        let joke = jokes[currentIndex]
        questionLabel.text = joke.question
        punchlineLabel.text = joke.punchline
    }
}
