//
//  HistoryViewController.swift
//  BMI21-HSJ
//
//  Created by 소프트웨어컴퓨터 on 12/2/26.
//

import UIKit

class HistoryViewController: UIViewController {

    @IBOutlet weak var historyLabel: UILabel!
    override func viewDidLoad() {
        super.viewDidLoad()

        // Do any additional setup after loading the view.
    }
    
    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        
        showHistory()
        newCount = 0
        
        tabBarController?.tabBar.items?[3].badgeValue = nil
    }

    func showHistory() {
        if gradeHistory.isEmpty {
            historyLabel.text = "아직 기록이 없습니다."
        } else {
            historyLabel.text = gradeHistory.prefix(10).joined(separator : "\n\n")
        }
    }
    
    @IBAction func clearHistory(_ sender: UIButton) {
        
        let alert = UIAlertController(
            title: "기록을 모두 지울까요?",
            message: "지운 기록은 되돌릴 수 없습니다.",
            preferredStyle: .alert
        )

        alert.addAction(UIAlertAction(
            title: "취소", style: .cancel
        ))

        alert.addAction(UIAlertAction(
            title: "지우기", style: .destructive
        ) { _ in
            gradeHistory.removeAll()
            self.showHistory()
        })

        present(alert, animated: true)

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
