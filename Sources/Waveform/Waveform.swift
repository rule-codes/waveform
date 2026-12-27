// UNFROZEN: a list of kinds that will grow
public enum Waveform: Hashable, Sendable, CaseIterable {
    case sine
    case triangle
    case sawtooth
    case square
}

extension Waveform {
    @inlinable
    public static func cycle<Scalar: BinaryFloatingPoint>(of phase: Scalar) -> Scalar {
        let part = phase - phase.rounded(.down)
        return part < 1 ? part : 0
    }

    @inlinable
    public func value<Scalar: BinaryFloatingPoint & Trigonometry.Circular>(at phase: Scalar) -> Scalar {
        guard phase.isFinite else { return .nan }
        let part = Self.cycle(of: phase)
        switch self {
        case .sine:
            let quarter: Scalar = 0.25
            let half: Scalar = 0.5
            let folded = part < half ? part : part - half
            let reach = folded <= quarter ? folded : half - folded
            let height = Scalar.sin(2.0 * Scalar.pi * reach)
            return part < half ? height : -height

        case .triangle:
            if part < 0.25 { return 4.0 * part }
            if part < 0.75 { return 2.0 - 4.0 * part }
            return 4.0 * part - 4.0

        case .sawtooth:
            return part < 0.5 ? 2.0 * part : 2.0 * part - 2.0

        case .square:
            return part < 0.5 ? 1 : -1
        }
    }
}
