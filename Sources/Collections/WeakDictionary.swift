//
//  WeakDictionary.swift
//  SwanCore
//
//  Created by Stanislav Pletnev on 2026-07-17.
//  Copyright © 2026 Anobisoft. Licensed under the MIT License.
//

/// A dictionary that stores its values using weak references.
///
/// Automatically purges dead key-value pairs during subscript lookups when the underlying
/// objects are released by the system.
///
/// Concurrent access to the same dictionary variable requires external
/// synchronization, including subscript lookups.
public struct WeakDictionary<Key: Hashable & Sendable, Value: AnyObject> {

    private var storage: [Key: WeakReference<Value>] = [:]

    public init() {}

    /// Accesses or modifies the weakly-held value associated with the given key.
    ///
    /// Setting a value to `nil` immediately discards the element node from the store.
    /// - Parameter key: A unique hashable structures identifier key sequence.
    /// - Returns: The weakly cached element object of type `Value`, or `nil` if missing or deallocated.
    public subscript(key: Key) -> Value? {
        mutating get {
            guard let wrapper = storage[key] else { return nil }

            if wrapper.wrapped == nil {
                storage.removeValue(forKey: key)
                return nil
            }

            return wrapper.wrapped
        }
        set {
            if let newValue = newValue {
                storage[key] = WeakReference(newValue)
            } else {
                storage.removeValue(forKey: key)
            }
        }
    }

    /// Explicitly removes the specified key and its associated weak value from the dictionary.
    /// - Parameter key: The unique key element sequence to remove.
    public mutating func removeValue(forKey key: Key) {
        storage.removeValue(forKey: key)
    }
}

// Copies share weak reference wrappers, which are only assigned at initialization.
extension WeakDictionary: @unchecked Sendable where Value: Sendable {}
