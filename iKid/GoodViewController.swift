//
//  GoodViewController.swift
//  iKid
//
//  Created by Nam Tran on 2/26/26.
//
import UIKit

class GoodViewController: UIViewController {
    
    @IBOutlet weak var questionLabel: UILabel!
    @IBOutlet weak var punchlineLabel: UILabel!
    
    var jokes: [(question: String, punchline: String)] = [
        ("Why did the math book look sad?", "Because it had too many problems."),
        ("Why did the duck fall in love with the dog?", "Because it was pure bread!")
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
