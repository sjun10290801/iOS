import UIKit
import AVKit

class VideoViewController: UIViewController {

    override func viewDidLoad() {
        super.viewDidLoad()
    }

    @IBAction func playVideo(_ sender: UIButton) {

        guard let videoPath = Bundle.main.path(
            forResource: "grade", ofType: "mp4")
        else {
            print("비디오 파일이 없습니다.")
            return
        }

        let videoURL = URL(filePath: videoPath)
        let player = AVPlayer(url: videoURL)

        let playerViewController = AVPlayerViewController()
        playerViewController.player = player

        self.present(playerViewController, animated: true) {
            player.play()
        }
    }

    @IBAction func showFormula(_ sender: UIButton) {

        let alert = UIAlertController(
            title: "평균 평점 계산 공식",
            message: """
            평균 평점 = (성적 × 이수학점)의 합 / 총 이수학점

            예시
            iOS : 3학점, A+ (4.5)
            데이터분석 : 2학점, A0 (4.0)

            (3 × 4.5 + 2 × 4.0) / 5 = 4.30
            """,
            preferredStyle: .alert
        )

        alert.addAction(UIAlertAction(
            title: "확인", style: .cancel
        ))

        present(alert, animated: true)
    }
}
