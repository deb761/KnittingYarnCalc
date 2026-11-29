public struct YarnWeight {
    public var name: String
    public var needles: String
    public var gauge: Int
    public var gaugeHigh: Int
    public var wpi: Int
    public var wpiHigh: Int
    public var length: Int
    public var weight: Int

    public init(
        name: String,
        needles: String,
        gauge: Int,
        gaugeHigh: Int = 0,
        wpi: Int,
        wpiHigh: Int = 0,
        length: Int,
        weight: Int
    ) {
        self.name = name
        self.needles = needles
        self.gauge = gauge
        self.gaugeHigh = gaugeHigh
        self.wpi = wpi
        self.wpiHigh = wpiHigh
        self.length = length
        self.weight = weight
    }
}
