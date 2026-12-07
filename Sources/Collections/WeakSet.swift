//
//  WeakSet.swift
//  SwanCore
//
//  Copyright © 2026 Anobisoft. Licensed under the MIT License.
//

/// An unordered set that holds its elements weakly.
///
/// Hashable objects are compared by value. Other objects are compared by identity.
/// Copies have independent membership. The set stops reporting an element once the
/// last strong reference to it is released. As with `Set`, properties used for
/// hashing and equality must remain stable while an element is a member.
public struct WeakSet<Element: AnyObject>: Sequence {

    private var storage: Set<HashableWeakReference<Element>> = []

    public init() {}

    /// The number of live elements. Takes O(n) time in the number of stored entries.
    public var count: Int {
        storage.reduce(into: 0) { count, reference in
            if reference.wrapped != nil {
                count += 1
            }
        }
    }

    /// Whether there are any live elements.
    public var isEmpty: Bool {
        !storage.contains { $0.wrapped != nil }
    }

    /// Returns whether an equal live element is a member.
    public func contains(_ member: Element) -> Bool {
        let reference = HashableWeakReference(member)
        return withExtendedLifetime(member) {
            storage.contains(reference)
        }
    }

    /// Discards expired entries and inserts a member, or returns an equal live member.
    /// Takes O(n) time in the number of stored entries.
    @discardableResult
    public mutating func insert(_ newMember: Element) -> (inserted: Bool, memberAfterInsert: Element) {
        removeDeallocated()
        let reference = HashableWeakReference(newMember)
        let result = storage.insert(reference)
        if result.inserted {
            return (true, newMember)
        }
        if let existing = result.memberAfterInsert.wrapped {
            return (false, existing)
        }

        // The matching object was released between comparison and retrieval.
        storage.remove(result.memberAfterInsert)
        storage.insert(reference)
        return (true, newMember)
    }

    /// Removes and returns the live element equal to the given object.
    @discardableResult
    public mutating func remove(_ member: Element) -> Element? {
        let reference = HashableWeakReference(member)
        return withExtendedLifetime(member) {
            storage.remove(reference)?.wrapped
        }
    }

    /// Removes all members and expired entries.
    public mutating func removeAll(keepingCapacity keepCapacity: Bool = false) {
        storage.removeAll(keepingCapacity: keepCapacity)
    }

    /// Discards entries for deallocated objects. Takes O(n) time.
    public mutating func removeDeallocated() {
        for reference in storage where reference.wrapped == nil {
            storage.remove(reference)
        }
    }

    /// Creates an iterator over a snapshot that retains the live elements.
    public func makeIterator() -> IndexingIterator<[Element]> {
        storage.compactMap(\.wrapped).makeIterator()
    }
}
