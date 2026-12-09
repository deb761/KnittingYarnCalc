import UIKit

final class WeightsController: UIViewController, UITableViewDelegate, UITableViewDataSource {
    @IBOutlet private weak var txtName: UILabel!
    @IBOutlet private weak var txtNeedles: UILabel!
    @IBOutlet private weak var txtGauge: UILabel!
    @IBOutlet private weak var txtWPI: UILabel!
    @IBOutlet private weak var txtDensity: UILabel!

    private var yarnWeights: [[String: Any]] = []

    override func viewDidLoad() {
        super.viewDidLoad()
        loadYarnWeights()
    }

    private func loadYarnWeights() {
        guard
            let url = Bundle.main.url(forResource: "YarnWeight", withExtension: "plist"),
            let data = try? Data(contentsOf: url),
            let weights = try? PropertyListSerialization.propertyList(
                from: data,
                options: [],
                format: nil
            ) as? [[String: Any]]
        else {
            yarnWeights = []
            return
        }

        yarnWeights = weights
    }

    func numberOfSections(in tableView: UITableView) -> Int {
        1
    }

    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        yarnWeights.count
    }

    func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
        120
    }

    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        guard
            let cell = tableView.dequeueReusableCell(withIdentifier: "WeightCell", for: indexPath) as? WeightCell,
            indexPath.row < yarnWeights.count
        else {
            assertionFailure("Expected a WeightCell and a valid row")
            return UITableViewCell()
        }

        let weight = yarnWeights[indexPath.row]
        guard
            let name = weight["name"] as? String,
            let needleValues = weight["needles"] as? [NSNumber],
            let gaugeValues = weight["gauge"] as? [NSNumber],
            let windings = weight["windings"] as? [NSNumber],
            let length = weight["length"] as? NSNumber,
            let ballWeight = weight["weight"] as? NSNumber,
            let firstNeedle = needleValues.first,
            let firstGauge = gaugeValues.first,
            let firstWinding = windings.first
        else {
            return cell
        }

        cell.lblName.text = NSLocalizedString(
            name + "-yarn",
            value: name.capitalized,
            comment: "Label for yarn weight name"
        )

        let needles = needleValues.map { KnittingNeedle(size: $0.doubleValue) }
        let countryCode = Locale.current.region?.identifier
        var needleSizes = ""

        if countryCode == "US" {
            if needles.count == 2, let lastNeedle = needles.last {
                needleSizes = "\(needles[0].us)-\(lastNeedle.us) US, "
            } else {
                needleSizes = "\(needles[0].us)+ US, "
            }
        }

        if needles.count == 2, let lastNeedle = needles.last {
            needleSizes += "\(needles[0].mm)-\(lastNeedle.mm)mm"
        } else {
            needleSizes += "\(needles[0].mm)+ mm"
        }

        let needleLabel = NSLocalizedString(
            "needle-size",
            value: "Needle sizes",
            comment: "Label representing a range of knitting needle sizes"
        )
        cell.lblNeedles.text = "\(needleLabel): \(needleSizes)"

        let gauge: String
        if gaugeValues.count == 2, let lastGauge = gaugeValues.last {
            gauge = "\(firstGauge)-\(lastGauge) "
        } else {
            gauge = "\(firstGauge) "
        }
        let gaugeLabel = NSLocalizedString(
            "gauge",
            value: "Gauge",
            comment: "Density of knitted stitches per 10cm"
        )
        let gaugeLength = NSLocalizedString(
            "gauge-length",
            value: "stitches/4\u{22} or 10cm",
            comment: "Length over which gauge is counted, either 4 inches or 10 cm"
        )
        cell.lblGauge.text = "\(gaugeLabel): \(gauge)\(gaugeLength)"

        let windingText: String
        if windings.count == 2, let lastWinding = windings.last {
            windingText = "\(firstWinding)-\(lastWinding)"
        } else {
            windingText = "\(firstWinding)"
        }
        cell.lblWpi.text = String(
            format: NSLocalizedString(
                "wpi",
                value: "%@ wpi (windings/inch)",
                comment: "Label for windings per inch"
            ),
            windingText
        )
        cell.lblDensity.text = String(
            format: NSLocalizedString(
                "density-phrase",
                value: "%@m per %@g ball",
                comment: "Yarn length per ball weight"
            ),
            locale: .current,
            length,
            ballWeight
        )

        return cell
    }
}
