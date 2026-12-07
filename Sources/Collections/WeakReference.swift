//
//  WeakReference.swift
//  SwanCore
//
//  Copyright © 2026 Anobisoft. Licensed under the MIT License.
//

/// Holds an object weakly so its lifetime is independent of this reference.
public final class WeakReference<Object: AnyObject> {

    /// The referenced object, or `nil` after it has been deallocated.
    public private(set) weak var wrapped: Object?

    public init(_ object: Object) {
        wrapped = object
    }
}
