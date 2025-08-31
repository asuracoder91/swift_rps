//
//  ViewController.swift
//  RPSgame
//
//  Created by 이경록 on 8/31/25.
//

import UIKit

class ViewController: UIViewController {

    
    @IBOutlet weak var mainLabel: UILabel!
    
    
    @IBOutlet weak var comImageView: UIImageView!
    @IBOutlet weak var myImageView: UIImageView!
    
    @IBOutlet weak var comChoiceLabel: UILabel!
    @IBOutlet weak var myChoiceLabel: UILabel!
    
    var myChoice : RPS = .rock
    var comChoice : RPS = RPS(rawValue: Int.random(in: 0...2))!
    
    
    
    override func viewDidLoad() {
        super.viewDidLoad()
        // 1) 첫번째/두번째 이미지뷰에 준비(묵) 이미지를 띄워야 함
        comImageView.image = #imageLiteral(resourceName: "ready")
        myImageView.image = UIImage(named: "ready.png")
        // 2) 첫번째/두번째 레이블에 "준비"라고 문자열을 띄워야 함
        comChoiceLabel.text = "준비"
        myChoiceLabel.text = "준비"
        
        
    }

    
    @IBAction func rpsButtonTapped(_ sender: UIButton) {
        // 가위, 바위, 보를 선택해서 그 정보를 저장해야됨
        let title = sender.currentTitle!
        switch title {
          case "가위":
            myChoice = .scissors
          case "바위":
            myChoice = .rock
        case "보":
            myChoice = .paper
        default:
            break
            
        }
        
    }
    

    @IBAction func selectButtonTapped(_ sender: UIButton) {
        // 1) 컴퓨터가 랜덤으로 선택한 것을 이미지뷰에 표시
        switch comChoice {
        case RPS.rock:
            comImageView.image = #imageLiteral(resourceName: "rock")
            comChoiceLabel.text = "바위"
        case RPS.scissors:
            comImageView.image = #imageLiteral(resourceName: "scissors")
            comChoiceLabel.text = "가위"
        case RPS.paper:
            comImageView.image = #imageLiteral(resourceName: "paper")
            comChoiceLabel.text = "보"
        }
        // 2) 컴퓨터가 랜덤 선택한 것을 레이블에 표시
        // 3) 내가 선택한 것을 이미지 뷰에 표시
        // 4) 내가 선택한 것을 레이블에 표시
        switch myChoice {
        case RPS.rock:
            myImageView.image = #imageLiteral(resourceName: "rock")
            myChoiceLabel.text = "바위"
        case RPS.scissors:
            myImageView.image = #imageLiteral(resourceName: "scissors")
            myChoiceLabel.text = "가위"
        case RPS.paper:
            myImageView.image = #imageLiteral(resourceName: "paper")
            myChoiceLabel.text = "보"
        }
        // 5) 컴퓨터가 선택한 것과 내가 선택한 것을 비교해서 이겼는지 졌는지 판단/표시
        if comChoice == myChoice {
            mainLabel.text = "비겼다"
        } else if (comChoice == .rock && myChoice == .paper) || (comChoice == .paper && myChoice == .scissors) || (comChoice == .scissors && myChoice == .rock) {
            mainLabel.text = "이겼다"
        } else {
            mainLabel.text = "졌다"
        }
    }
    
    
    @IBAction func resetButtonTapped(_ sender: UIButton) {
        // 1) 컴퓨터가 준비 상태를 이미지뷰에 표시
        comImageView.image = UIImage.ready
        // 2) 컴퓨터가 준비 상태를 레이블에 표시
        comChoiceLabel.text = "준비"
        // 3) 내 선택 이미지뷰에도 준비 이미지 표시
        myImageView.image = UIImage.ready
        // 4) 내 선택 레이블에도 준비 표시
        myChoiceLabel.text = "준비"
        // 5) 메인 레이블을선택하세요로 바꿈
        mainLabel.text = "선택하세요"
        // 6) 컴퓨터가 다시 랜덤 가위/바위/보를 선택하고 저장
        comChoice = RPS(rawValue: Int.random(in: 0...2))!
        
    }
    
}
