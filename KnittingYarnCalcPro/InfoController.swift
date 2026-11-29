import UIKit

final class InfoController: UIViewController {
    @IBAction func touchedIcon8(_ sender: Any) {
        guard let url = URL(string: "https://icons8.com/") else { return }
        UIApplication.shared.open(url)
    }
}
