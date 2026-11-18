//
//  ViewController.swift
//  BMIhsj
//
//  Created by 소프트웨어컴퓨터 on 11/4/26.
//

import UIKit

// var bmiHistory: [String] = [] //1. 기록을 저장할 빈(empty) 배열, 배열은 다음학기
var bmiHistory: [String] = // 기록 배열
UserDefaults.standard.stringArray(forKey: "history") ?? [] {
    // 처음 쓸 때 한번: 휴대폰에 저장된 배열을 불러옴, 없으면 빈 배열로 설정
    didSet { // 프로퍼티 감시자(Property Observer)
        // bmiHistory의 값이 변경된 직후에 자동으로 실행되는 코드 블록
        // bmiHistory.append(), bmiHistory.remove()를 실행하는 순간 자동 실행
        UserDefaults.standard.set(bmiHistory, forKey: "history")
        // 바뀐 배열 전체를 "history"라는 이름(key)으로 휴대폰에 저장(덮어쓰기)
    }
}
var newCount = 0 //1. History탭에서 확인하지 않은 새 기록 수(배지용)

class ViewController: UIViewController {
    @IBOutlet weak var txtHeight: UITextField!
    @IBOutlet weak var txtWeight: UITextField!
    @IBOutlet weak var lblResult: UILabel!
    
    @IBAction func calcBmi(_ sender: UIButton) {
        if txtHeight.text == "" || txtWeight.text == "" {
            lblResult.textColor = .black
            lblResult.text = "키와 체중을 입력하세요!"
            return
        } else {
            let height = Double(txtHeight.text!)! //과제
            let weight = Double(txtWeight.text!)!
            //print(height,weight)
            let bmi = weight/(height*height*0.0001)
            let shortenedBmi = String(format: "%.1f", bmi)
            var body = ""
            var color = UIColor.white
            if bmi >= 40 {
                color = UIColor(displayP3Red: 1.0, green: 0.0, blue: 0.0, alpha: 1.0)
                body = "3단계 비만"
            } else if bmi >= 30 && bmi < 40 {
                color = UIColor(displayP3Red: 0.7, green: 0.0, blue: 0.0, alpha: 1.0)
                body = "2단계 비만"
            } else if bmi >= 25 && bmi < 30 {
                color = UIColor(displayP3Red: 0.4, green: 0.0, blue: 0.0, alpha: 1.0)
                body = "1단계 비만"
            } else if bmi >= 18.5 && bmi < 25 {
                color = UIColor(displayP3Red: 0.0, green: 0.0, blue: 1.0, alpha: 1.0)
                body = "정상"
            } else {
                color = UIColor(displayP3Red: 0.0, green: 1.0, blue: 0.0, alpha: 1.0)
                body = "저체중"
            }
            //print("BMI:\(shortenedBmi), 판정:\(body)")
            lblResult.backgroundColor = color
            lblResult.clipsToBounds = true
            lblResult.layer.cornerRadius = 10
            lblResult.text = "BMI:\(shortenedBmi), 판정:\(body)"
            
            let formatter = DateFormatter() // 날짜를 문자열로 바꿔 줌
            formatter.dateFormat = "M/d HH:mm" // 모양: 월/일 시:분 (예: 11/14 12:10)
            let now = formatter.string(from: Date())
            bmiHistory.insert("* " + now + " BMI:\(shortenedBmi), 판정:\(body)", at: 0)
            print(bmiHistory)
            newCount += 1
            tabBarController?.tabBar.items?[3].badgeValue = "\(newCount)"
            
        }
    }
    override func viewDidLoad() {
        super.viewDidLoad()
        // Do any additional setup after loading the view.
    }
    
    
}

