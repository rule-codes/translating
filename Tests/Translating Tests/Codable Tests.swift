import Foundation
import Testing

@testable import Translating

@Suite
struct `Codable Tests` {

    private static func encode<Value: Encodable>(
        _ value: Value,
        sortedKeys: Bool = false
    ) throws
        -> [UInt8]
    {
        let encoder = JSONEncoder()
        encoder.outputFormatting = sortedKeys ? [.sortedKeys] : []
        return Array(try encoder.encode(value))
    }

    private static func decode<Value: Decodable>(
        _ type: Value.Type,
        from bytes: [UInt8]
    ) throws
        -> Value
    {
        try JSONDecoder().decode(type, from: Data(bytes))
    }

    private struct Fixture: Codable {
        var `default`: String
        var dictionary: [IETF.BCP.`47`.Tag: String]
    }

    private struct LegacyFixture: Codable {
        var `default`: String
        var dictionary: [IETF.BCP.`47`.Tag: String]
        var fallbackCache: [IETF.BCP.`47`.Tag: String]
    }

    @Test
    func `Encoded payload matches the default-plus-dictionary wire format`() throws {
        let value = Translating.Translated<String>(default: "Hello", dictionary: [.dutch: "Hallo"])
        let encoded = try Self.encode(value, sortedKeys: true)
        let expected = try Self.encode(
            Fixture(default: "Hello", dictionary: [.dutch: "Hallo"]),
            sortedKeys: true
        )
        #expect(
            String(decoding: encoded, as: UTF8.self) == String(decoding: expected, as: UTF8.self)
        )
    }

    @Test
    func `Decodes a payload containing only default and dictionary`() throws {
        let fixture = try Self.encode(
            Fixture(default: "Hello", dictionary: [.dutch: "Hallo"])
        )
        let value = try Self.decode(Translating.Translated<String>.self, from: fixture)
        #expect(value.default == "Hello")
        #expect(value[.dutch] == "Hallo")
    }

    @Test
    func `Tolerates a legacy payload carrying the fallbackCache key`() throws {
        let fixture = try Self.encode(
            LegacyFixture(default: "Hello", dictionary: [.dutch: "Hallo"], fallbackCache: [:])
        )
        let value = try Self.decode(Translating.Translated<String>.self, from: fixture)
        #expect(value.default == "Hello")
        #expect(value[.dutch] == "Hallo")
    }

    @Test
    func `Round trip preserves default and dictionary`() throws {
        let value = Translating.Translated<String>(
            default: "Hello",
            dictionary: [.dutch: "Hallo", .french: "Bonjour"]
        )
        let decoded = try Self.decode(
            Translating.Translated<String>.self,
            from: Self.encode(value)
        )
        #expect(decoded.default == value.default)
        #expect(decoded.dictionary == value.dictionary)
    }
}
