import Foundation
import Testing
import SwanCore

struct WeakSetTests {

    private final class Token {}

    private func makeSet<Element: AnyObject>(of _: Element.Type) -> WeakSet<Element> {
        WeakSet()
    }

    private final class Member: NSObject {
        let value: Int

        init(_ value: Int = 0) {
            self.value = value
        }

        override func isEqual(_ object: Any?) -> Bool {
            (object as? Member)?.value == value
        }

        override var hash: Int { 0 }
    }

    @Test
    func membershipUsesEqualityAndPreservesUnequalHashCollisions() {
        let first = Member(1)
        let equal = Member(1)
        let second = Member(2)
        var set = makeSet(of: Member.self)

        #expect(set.insert(first).inserted)
        let duplicate = set.insert(equal)
        #expect(!duplicate.inserted)
        #expect(duplicate.memberAfterInsert === first)
        #expect(set.contains(equal))
        #expect(set.insert(second).inserted)
        #expect(set.count == 2)

        var copy = set
        #expect(copy.remove(equal) === first)
        #expect(!copy.contains(first))
        #expect(copy.contains(second))
        #expect(set.contains(first))

        copy.removeAll()
        #expect(copy.isEmpty)
        #expect(set.count == 2)
    }

    @Test
    func nonHashableElementsUseObjectIdentity() {
        let first = Token()
        let second = Token()
        var set = WeakSet<Token>()

        #expect(set.insert(first).inserted)
        #expect(!set.insert(first).inserted)
        #expect(!set.contains(second))
        #expect(set.insert(second).inserted)
        #expect(set.count == 2)
        #expect(set.remove(first) === first)
        #expect(set.contains(second))
    }

    @Test
    func deallocatedMembersDisappearFromCountAndIteration() {
        var set = WeakSet<Member>()
        do {
            let member = Member()
            set.insert(member)
            withExtendedLifetime(member) {
                #expect(Array(set).count == 1)
            }
        }

        #expect(set.isEmpty)
        #expect(set.count == 0)
        #expect(Array(set).isEmpty)

        let liveMember = Member()
        #expect(set.insert(liveMember).inserted)
        set.removeDeallocated()
        #expect(set.contains(liveMember))
    }
}
