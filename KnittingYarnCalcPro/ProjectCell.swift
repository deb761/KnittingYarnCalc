import UIKit

final class ProjectCell: UICollectionViewCell {
    @IBOutlet weak var image: UIImageView!
    @IBOutlet weak var lblName: UILabel!
    var project: Project!
}
