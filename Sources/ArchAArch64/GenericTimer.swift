private import AsmSupport
private import Hardware

package struct GenericTimer: ~Copyable {
    package var freq: UInt64

    package init() {
        self.freq = UInt64(CNTFRQ_EL0.read().freq)
    }
}

extension GenericTimer: Timer {
    @_transparent
    @export(implementation)
    package var counter: UInt64 { CNTPCT_EL0.read().count }

    package func enable() {
        enableTimer()
    }

    package func disable() {
        disableTimer()
    }
}
