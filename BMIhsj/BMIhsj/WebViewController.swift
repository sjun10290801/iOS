//
//  WebViewController.swift
//  BMIhsj
//
//  Created by 소프트웨어컴퓨터 on 11/11/26.
//

import UIKit
import WebKit

class WebViewController: UIViewController {
    @IBOutlet weak var webView: WKWebView!
    
    @IBAction func goNaver(_ sender: UIButton) {
//        guard let url = URL(string : "https://m.n111aver.com") else { return }
//            let request = URLRequest(url : url)
//            webView.load(request)
        
//        if let url = URL(string: "https://sjun1029.tistory.com") {
//            let request = URLRequest(url: url)
//            webView.load(request)
//        }
        let url = URL(string : "https://m.n111aver.com")
                let request = URLRequest(url : url!)
                webView.load(request)
        
    }
    override func viewDidLoad() {
        super.viewDidLoad()

        let url = URL(string : "https://sjun1029.tistory.com/")
        let request = URLRequest(url : url!)
        webView.load(request)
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
