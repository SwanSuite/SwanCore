import Testing
import SwanCore

struct HashableWeakReferenceTests {

    private final class Token {}

    @Test
    func equalityAndSetMembershipSurviveDeallocation() {
        let first: HashableWeakReference<Token>
        let duplicate: HashableWeakReference<Token>
        let different: HashableWeakReference<Token>
        let references: Set<HashableWeakReference<Token>>

        do {
            let object = Token()
            let other = Token()
            first = HashableWeakReference(object)
            duplicate = HashableWeakReference(object)
            different = HashableWeakReference(other)
            references = [first, different]
            withExtendedLifetime((object, other)) {
                #expect(first == duplicate)
                #expect(first != different)
            }
        }

        #expect(first.wrapped == nil)
        #expect(duplicate.wrapped == nil)
        #expect(different.wrapped == nil)
        #expect(references.count == 2)
        #expect(references.contains(duplicate))
        #expect(references.contains(different))
    }
}
