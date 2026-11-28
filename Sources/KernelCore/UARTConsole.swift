package import Hardware

package struct UARTConsole<T: ~Copyable & UART>: ~Copyable {
    package let uart: T

    @inline(always)
    @export(implementation)
    package init(uart: consuming T) {
        self.uart = uart
    }
}

extension UARTConsole: Console where T: ~Copyable {
    @inline(always)
    @export(implementation)
    package func write(_ c: UInt8) {
        self.uart.putchar(c)
    }
}
