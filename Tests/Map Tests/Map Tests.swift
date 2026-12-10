import Map
import Map_Test_Support
import Testing

enum `Map Tests` {}

extension `Map Tests` {
    @Suite
    struct `Map transforms values independently` {

        @Test
        func `a standalone map preserves typed failure`() {
            let map = Map::Map<Int, String, Rejected> { value throws(Rejected) in
                guard value >= 0 else { throw .negative }
                return String(value)
            }
            do throws(Rejected) {
                #expect(try map(42) == "42")
                _ = try map(-1)
                Issue.record("Expected rejection")
            } catch {
                #expect(error == .negative)
            }
        }

        @Test
        func `a standalone map carries a scoped result`() {
            let map = Map::Map<Span<Int>, Span<Int>, Never> {
                (source: consuming Span<Int>) in source
            }
            let values = [10, 20]
            let result = map(values.span)
            #expect(result[0] == 10)
            #expect(result[1] == 20)
        }

        @Test
        func `a map forwards its transform`() {
            let doubled = Map<Int, Int, Never>.Laws.forwarding({ $0 * 2 }, 21)
            let accepted = Map<Int, String, Rejected>.Laws.forwarding(Self.checked, 42)
            let rejected = Map<Int, String, Rejected>.Laws.forwarding(Self.checked, -1)
            #expect(doubled)
            #expect(accepted)
            #expect(rejected)
        }

        @Test
        func `the identity map returns its source`() {
            let number = Map<Int, Int, Never>.Laws.identity(42)
            let text = Map<String, String, Never>.Laws.identity("answer")
            #expect(number)
            #expect(text)
        }

        @Test
        func `two maps compose into one`() {
            let total = Map<Int, String, Never>.Laws.composition({ $0 + 1 }, then: { String($0) }, 41)
            let accepted = Map<Int, Int, Rejected>.Laws.composition(Self.checked, then: Self.counted, 42)
            let rejected = Map<Int, Int, Rejected>.Laws.composition(Self.checked, then: Self.counted, -1)
            #expect(total)
            #expect(accepted)
            #expect(rejected)
        }

        private static func checked(_ value: Int) throws(Rejected) -> String {
            guard value >= 0 else { throw .negative }
            return String(value)
        }

        private static func counted(_ text: String) throws(Rejected) -> Int {
            text.count
        }

        private enum Rejected: Swift::Error { case negative }
    }
}
