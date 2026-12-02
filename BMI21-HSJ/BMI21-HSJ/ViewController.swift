//
//  ViewController.swift
//  BMI21-HSJ
//
//  Created by 소프트웨어컴퓨터 on 12/2/26.
//

import UIKit

// 계산 기록 저장
var gradeHistory: [String] =
    UserDefaults.standard.stringArray(forKey: "history") ?? [] {
    didSet {
        UserDefaults.standard.set(gradeHistory, forKey: "history")
    }
}

var newCount = 0

class ViewController: UIViewController {

    @IBOutlet weak var lblResult: UILabel!
    @IBOutlet weak var lblSubjects: UILabel!
    @IBOutlet weak var txtGrade: UITextField!
    @IBOutlet weak var txtCredit: UITextField!
    @IBOutlet weak var txtSubject: UITextField!
    
    // 과목명, 이수학점, 성적 평점 저장
        var subjectNames: [String] = []
        var credits: [Int] = []
        var grades: [Double] = []
    
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        lblSubjects.text = "등록된 과목이 없습니다."
        lblResult.text = "평균 평점 : 0.00 / 4.5"
    }

    @IBAction func addSubject(_ sender: UIButton) {
        if txtSubject.text == "" ||
            txtCredit.text == "" ||
            txtGrade.text == "" {

            lblResult.text = "모든 항목을 입력하세요."
            return
        }

        guard let credit = Int(txtCredit.text!),
              credit > 0 else {
            lblResult.text = "이수학점을 확인하세요."
            return
        }

        var grade = 0.0

        switch txtGrade.text! {
        case "A+": grade = 4.5
        case "A0": grade = 4.0
        case "B+": grade = 3.5
        case "B0": grade = 3.0
        case "C+": grade = 2.5
        case "C0": grade = 2.0
        case "D+": grade = 1.5
        case "D0": grade = 1.0
        case "F": grade = 0.0
        default:
            lblResult.text = "성적을 확인하세요."
            return
        }

        // 세 배열에 과목 정보 저장
        subjectNames.append(txtSubject.text!)
        credits.append(credit)
        grades.append(grade)

        showSubjects()

        // 입력창 초기화
        txtSubject.text = ""
        txtCredit.text = ""
        txtGrade.text = ""

        lblResult.text = "과목이 추가되었습니다."
    }
    
    // 등록된 과목 출력
    func showSubjects() {

        if subjectNames.isEmpty {
            lblSubjects.text = "등록된 과목이 없습니다."
        } else {

            var result = ""

            for i in 0..<subjectNames.count {
                result += "\(subjectNames[i]) / "
                result += "\(credits[i])학점 / "
                result += "\(grades[i])\n"
            }

            lblSubjects.text = result
        }
    }
    
    @IBAction func calcGrade(_ sender: UIButton) {
        if subjectNames.isEmpty {
            lblResult.text = "과목을 먼저 추가하세요."
            return
        }

        var totalScore = 0.0
        var totalCredit = 0

        for i in 0..<subjectNames.count {
            totalScore += grades[i] * Double(credits[i])
            totalCredit += credits[i]
        }

        let gpa = totalScore / Double(totalCredit)
        let result = String(format: "%.2f", gpa)

        lblResult.text = "평균 평점 : \(result) / 4.5"

        // 현재 날짜와 시간
        let formatter = DateFormatter()
        formatter.dateFormat = "M/d HH:mm"
        let now = formatter.string(from: Date())

        // 계산 기록 저장
        gradeHistory.insert(
            "\(now) | 총 \(totalCredit)학점 / 평점 \(result)",
            at: 0)

        // 새 기록 배지 표시
        newCount += 1
        tabBarController?.tabBar.items?[3].badgeValue =
            "\(newCount)"
    }
    
    @IBAction func resetGrade(_ sender: UIButton) {
        subjectNames.removeAll()
        credits.removeAll()
        grades.removeAll()

        txtSubject.text = ""
        txtCredit.text = ""
        txtGrade.text = ""

        showSubjects()

        lblResult.text = "평균 평점 : 0.00 / 4.5"
    }
    
}

