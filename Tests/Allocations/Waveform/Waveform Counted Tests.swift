#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Testing
    import Waveform

    extension Allocations {
        @Test
        func `Waveform value`() {
            let phase = 0.3
            Self.record("Waveform.value(at:)", expected: 0) { Benchmark.consume(Waveform.sine.value(at: phase)) }
        }
    }
#endif
