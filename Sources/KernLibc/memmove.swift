private import LibcHeader

/// <https://pubs.opengroup.org/onlinepubs/9799919799/functions/memmove.html>.
@c
@implementation
@export(interface)
public func memmove(
    _ dst: UnsafeMutableRawPointer?,
    _ src: UnsafeRawPointer?,
    _ n: Int,
) -> UnsafeMutableRawPointer? {
    guard let dst = unsafe dst, let src = unsafe src else { return nil }
    if unsafe dst < src {
        // TODO: copy word-by-word if possible
        var i = 0
        while i < n {
            unsafe dst.storeBytes(of: src.load(fromByteOffset: i, as: UInt8.self), toByteOffset: i, as: UInt8.self)
            i &+= 1
        }
    } else {
        // TODO: copy word-by-word if possible
        var i = n
        while i > 0 {
            i &-= 1
            unsafe dst.storeBytes(of: src.load(fromByteOffset: i, as: UInt8.self), toByteOffset: i, as: UInt8.self)
        }
    }
    return unsafe dst
}
