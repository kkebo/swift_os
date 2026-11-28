private import LibcHeader

/// <https://pubs.opengroup.org/onlinepubs/9799919799/functions/memcpy.html>.
@c
@implementation
@export(interface)
public func memcpy(
    _ dst: UnsafeMutableRawPointer?,
    _ src: UnsafeRawPointer?,
    _ n: Int,
) -> UnsafeMutableRawPointer? {
    guard let dst = unsafe dst, let src = unsafe src else { return nil }
    // TODO: copy word-by-word if possible
    var i = 0
    while i < n {
        unsafe dst.storeBytes(of: src.load(fromByteOffset: i, as: UInt8.self), toByteOffset: i, as: UInt8.self)
        i &+= 1
    }
    return unsafe dst
}
