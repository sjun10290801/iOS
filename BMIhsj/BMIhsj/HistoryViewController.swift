//
//  HistoryViewController.swift
//  BMIhsj
//
//  Created by CMAC_43 on 11/18/26.
//

import UIKit

class HistoryViewController: UIViewController {
    @IBOutlet weak var historyLabel: UILabel!
    
    @IBAction func clearHistory(_ sender: UIButton) {
        let alert = UIAlertController(title: "기록을 모두 지울까요?",
                                      message: "지운 기록은 되돌릴 수 없습니다.", // 안내 문구
                                      preferredStyle: .alert) // 가운데 뜨는 알림 창 모양
        
        alert.addAction(UIAlertAction(title: "취소", style: .cancel)) // "취소" 버튼 (아무것도 안 함)
        alert.addAction(UIAlertAction(title: "지우기", style: .destructive) { _ in
            //데이터를 삭제하거나 변경하는 위험한 동작임을 나타내는 스타일(버튼 글씨 빨간색)
            //UIAlertAction을 만들 때 실행되는 클로저는 '어떤 버튼이 눌렸는지'를 action이라는 매개변수로 전달받음.
            //클로저 코드 내부에서 action을 사용하지 않겠다고 컴파일러에게 알려주기 위해 _ 사용
            bmiHistory.removeAll() // 배열 내용 전부 삭제
            self.showHistory() // 화면 다시 그리기. 클로저 내부라 self.반드시 써야 함
        })
        present(alert, animated: true) // 확인 창 띄우기
    }
    
    func showHistory() { // 기록을 화면에 표시하는 함수
        if bmiHistory.isEmpty { //배열이 비어있으면
            historyLabel.text = "아직 기록이 없습니다"
        } else {
            historyLabel.text = bmiHistory.prefix(10).joined(separator: "\n")
            // 배열의 앞 10개를 줄바꿈으로 이어 붙여 표시
        }
    }
    
    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated) // 부모 동작 실행
        showHistory() // 기록 새로 그리기
        newCount = 0 // 기록을 확인했으므로 새 기록 개수 0
        tabBarController?.tabBar.items?[3].badgeValue = nil // 배지 지우기
        print("viewWillAppear")
    }
    
    override func viewDidAppear(_ animated: Bool) {
        print("viewDidAppear")
    }
    
    
    override func viewDidLoad() {
        super.viewDidLoad()
        print("viewDidLoad")
    }
    
    
    /*
     // MARK: - Navigation
     
     // In a storyboard-based application, you will often want to do a little preparation before navigation
     override func prepare(for segue: UIStoryboardSegue, sender: Any?) {
     // Get the new view controller using segue.destination.
     // Pass the selected object to the new view controller.
     }
     */
    
}
