import UIKit

protocol DimensionCellDelegate: AnyObject {
    func didChangeDimension()
}

final class DimensionCell: UITableViewCell, UIPickerViewDelegate, UIPickerViewDataSource, UITextFieldDelegate {
    @IBOutlet weak var dimensionLabel: UILabel!
    @IBOutlet weak var valueField: UITextField!
    @IBOutlet weak var unitsField: UITextField!

    private var picker = UIPickerView()
    var units: [String] = []
    var dimension: DimensionProtocol?
    weak var delegate: DimensionCellDelegate?

    func didCreate(controller: DimensionCellDelegate, dimension: DimensionProtocol) {
        delegate = controller
        self.dimension = dimension

        valueField.isEnabled = !dimension.readOnly
        valueField.borderStyle = dimension.readOnly ? .none : .roundedRect
        valueField.delegate = dimension.readOnly ? nil : self

        picker.delegate = self
        picker.dataSource = self
        picker.backgroundColor = .systemBackground

        let toolbar = UIToolbar()
        let spacer = UIBarButtonItem(barButtonSystemItem: .flexibleSpace, target: nil, action: nil)
        let doneButton = UIBarButtonItem(
            title: NSLocalizedString("done", value: "Done", comment: "Dismiss the units picker"),
            style: .done,
            target: self,
            action: #selector(doneButtonAction)
        )
        toolbar.items = [spacer, doneButton]
        toolbar.sizeToFit()

        unitsField.inputAccessoryView = toolbar
        unitsField.inputView = picker
        unitsField.delegate = self
        setValues()
    }

    @objc private func doneButtonAction() {
        unitsField.endEditing(true)
    }

    required init?(coder: NSCoder) {
        super.init(coder: coder)
    }

    func numberOfComponents(in pickerView: UIPickerView) -> Int {
        1
    }

    func pickerView(_ pickerView: UIPickerView, numberOfRowsInComponent component: Int) -> Int {
        units.count
    }

    func pickerView(_ pickerView: UIPickerView, titleForRow row: Int, forComponent component: Int) -> String? {
        guard units.indices.contains(row) else { return nil }
        return units[row]
    }

    func pickerView(_ pickerView: UIPickerView, didSelectRow row: Int, inComponent component: Int) {
        guard units.indices.contains(row), let dimension else { return }
        unitsField.text = units[row]
        dimension.unitIndex = row
        unitsField.endEditing(true)
        delegate?.didChangeDimension()
    }

    func textFieldShouldBeginEditing(_ textField: UITextField) -> Bool {
        textField !== valueField || dimension?.readOnly == false
    }

    func textFieldDidEndEditing(_ textField: UITextField) {
        guard textField === valueField, let dimension else { return }
        dimension.valueString = valueField.text ?? ""
        valueField.text = dimension.valueString
        delegate?.didChangeDimension()
    }

    private func setValues() {
        guard let dimension else { return }
        if units.indices.contains(dimension.unitIndex) {
            unitsField.text = units[dimension.unitIndex]
        }
        valueField.text = dimension.valueString
        if units.indices.contains(dimension.unitIndex) {
            picker.selectRow(dimension.unitIndex, inComponent: 0, animated: false)
        }
        delegate?.didChangeDimension()
    }
}
