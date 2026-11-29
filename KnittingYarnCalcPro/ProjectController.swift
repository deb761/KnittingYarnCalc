import UIKit

final class ProjectController: UITableViewController, DimensionCellDelegate {
    var project: Project!
    private var dimensionCells: [String: DimensionCell] = [:]

    override func viewDidLoad() {
        super.viewDidLoad()
        view.addGestureRecognizer(
            UITapGestureRecognizer(target: view, action: #selector(UIView.endEditing(_:)))
        )
    }

    func didChangeDimension() {
        project.calcYarnRequired()
        dimensionCells["yarn"]?.valueField.text = project.yarnDimension.valueString
        dimensionCells["balls"]?.valueField.text = project.ballsDimension.valueString
    }

    override func numberOfSections(in tableView: UITableView) -> Int {
        2
    }

    override func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        section == 0 ? 1 : project.dimensionOrder.count
    }

    override func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        if indexPath.section == 0 {
            guard let cell = tableView.dequeueReusableCell(
                withIdentifier: "NameImage",
                for: indexPath
            ) as? NameImageCell else {
                assertionFailure("Expected a NameImageCell")
                return UITableViewCell()
            }

            cell.nameLabel.text = NSLocalizedString(
                project.name.lowercased(),
                value: project.name,
                comment: project.name + " project name"
            )
            cell.projectImage.image = project.image
            return cell
        }

        let name = project.dimensionOrder[indexPath.row]
        guard
            let dimension = project.dimensions[name],
            let cell = tableView.dequeueReusableCell(
                withIdentifier: "DimensionRow",
                for: indexPath
            ) as? DimensionCell
        else {
            assertionFailure("Expected a dimension and DimensionCell for row \(indexPath.row)")
            return UITableViewCell()
        }

        cell.units = dimension.units
        cell.textLabel?.text = dimension.name
        cell.didCreate(controller: self, dimension: dimension)
        dimensionCells[name] = cell
        return cell
    }
}
