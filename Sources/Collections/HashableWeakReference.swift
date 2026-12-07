//
//  HashableWeakReference.swift
//  SwanCore
//
//  Copyright © 2026 Anobisoft. Licensed under the MIT License.
//

/// Holds an object weakly and captures its hash at initialization.
///
/// Live objects use their `Hashable` equality when available, or object identity
/// otherwise. Expired references compare by their captured hash and identifier.
public final class HashableWeakReference<Object: AnyObject> {

    /// The referenced object, or `nil` after it has been deallocated.
    public private(set) weak var wrapped: Object?

    private let metadata: (hashValue: Int, id: ObjectIdentifier)

    public init(_ object: Object) {
        wrapped = object
        let id = ObjectIdentifier(object)
        metadata = ((object as? AnyHashable)?.hashValue ?? id.hashValue, id)
    }
}

extension HashableWeakReference: Hashable {
    public static func == (lhs: HashableWeakReference<Object>, rhs: HashableWeakReference<Object>) -> Bool {
        guard lhs.metadata.hashValue == rhs.metadata.hashValue else { return false }

        switch (lhs.wrapped, rhs.wrapped) {
        case let (left?, right?):
            if let left = left as? AnyHashable, let right = right as? AnyHashable {
                return left == right
            }
            return left === right
        case (nil, nil):
            return lhs.metadata == rhs.metadata
        default:
            return false
        }
    }

    public func hash(into hasher: inout Hasher) {
        hasher.combine(metadata.hashValue)
    }
}
