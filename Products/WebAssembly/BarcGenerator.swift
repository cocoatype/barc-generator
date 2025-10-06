@main
struct BarcGenerator {
    static func main() {}
}

@_expose(wasm, "hello")
func hello(_ name: [UInt8]) {
    print("Hello, \(name)!")
}

