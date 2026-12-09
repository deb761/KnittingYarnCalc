import UIKit

private let reuseIdentifier = "projectCell"

final class ProjectListController: UICollectionViewController, UICollectionViewDelegateFlowLayout {
    private let projects: [Project] = [
        Mittens(name: "Mittens"),
        Gloves(name: "Gloves"),
        Socks(name: "Socks"),
        Tam(name: "Tam"),
        Scarf(name: "Scarf"),
        Toque(name: "Toque"),
        Sweater(name: "Sweater"),
        Vest(name: "Vest"),
        Blanket(name: "Blanket")
    ]

    override func collectionView(
        _ collectionView: UICollectionView,
        numberOfItemsInSection section: Int
    ) -> Int {
        projects.count
    }

    override func collectionView(
        _ collectionView: UICollectionView,
        cellForItemAt indexPath: IndexPath
    ) -> UICollectionViewCell {
        guard let cell = collectionView.dequeueReusableCell(
            withReuseIdentifier: reuseIdentifier,
            for: indexPath
        ) as? ProjectCell else {
            assertionFailure("Expected a ProjectCell for reuse identifier \(reuseIdentifier)")
            return UICollectionViewCell()
        }

        let project = projects[indexPath.item]
        cell.project = project
        cell.image.image = project.thumbnail
        cell.backgroundColor = .clear
        cell.lblName.text = NSLocalizedString(
            project.name.lowercased(),
            value: project.name,
            comment: "Project name"
        )
        return cell
    }

    func collectionView(
        _ collectionView: UICollectionView,
        layout collectionViewLayout: UICollectionViewLayout,
        sizeForItemAt indexPath: IndexPath
    ) -> CGSize {
        CGSize(width: 108, height: 156)
    }

    override func prepare(for segue: UIStoryboardSegue, sender: Any?) {
        guard
            segue.identifier == "ShowProject",
            let cell = sender as? ProjectCell,
            let controller = segue.destination as? ProjectController
        else {
            return
        }

        controller.project = cell.project
    }
}
