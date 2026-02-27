//
//  PunViewController.swift
//  iKid
//
//  Created by Nam Tran on 2/26/26.
//
import UIKit

class PunViewController: UIViewController {
    
    @IBOutlet weak var questionLabel: UILabel!
    @IBOutlet weak var punchlineLabel: UILabel!
    
    var jokes: [(question: String, punchline: String)] = [
        ("I used to be a banker", "But I lost interest."),
        ("I'm reading a book about anti-gravity", "It's impossible to put down!")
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
