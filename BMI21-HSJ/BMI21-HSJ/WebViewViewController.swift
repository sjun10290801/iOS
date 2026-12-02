//
//  WebViewViewController.swift
//  BMI21-HSJ
//
//  Created by 소프트웨어컴퓨터 on 12/2/26.
//

import UIKit
import WebKit

class WebViewViewController: UIViewController {

    override func viewDidLoad() {
        super.viewDidLoad()

        guard let url = URL(string: "https://portal.induk.ac.kr")
        else { return }

        let request = URLRequest(url: url)
        webView.load(request)
    }
    
    @IBAction func goSchool(_ sender: UIButton) {
        guard let url = URL(string: "https://www.induk.ac.kr")
        else { return }

        let request = URLRequest(url: url)
        webView.load(request)
    }
    
    @IBAction func goPortal(_ sender: UIButton) {
        guard let url = URL(string: "https://portal.induk.ac.kr/p/BO06?encQS=%2Flbtly3nZGh8wKYDiSbunpCC6hhZvkJFJDMDyTjg9NaL%2FZtYrKWuvHRA%2BgpRb3uS%2FygiehqLHAdq%0A1MAszCAIyQC%2FPuQ8OODpD5rSXQbXb%2FiwAHb9m2%2BqUTxJCOLvPqwIxUkQV1vWrGcv1bPLiWftr9oc%0AkhLgZ4McNodzn8CU4hI%3D")
        else { return }

        let request = URLRequest(url: url)
        webView.load(request)
    }
    
    @IBOutlet weak var webView: WKWebView!
    
    /*
    // MARK: - Navigation

    // In a storyboard-based application, you will often want to do a little preparation before navigation
    override func prepare(for segue: UIStoryboardSegue, sender: Any?) {
        // Get the new view controller using segue.destination.
        // Pass the selected object to the new view controller.
    }
    */

}
