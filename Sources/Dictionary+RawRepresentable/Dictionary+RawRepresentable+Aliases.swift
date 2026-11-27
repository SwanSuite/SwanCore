//
//  Dictionary+RawRepresentable+Aliases.swift
//  SwanCore
//
//  Copyright © 2026 Anobisoft. Licensed under the MIT License.
//

public extension Dictionary where Key: RawRepresentable {
    /// Converts a dictionary with `RawRepresentable` keys into a dictionary indexed by their raw values.
    ///
    /// Goes from `[EnumKey: Value]` to `[RawKey: Value]`.
    @inlinable
    func mapKeysToRawValues<K: Hashable>() -> [K: Value]
    where Key.RawValue == K {
        mapKeys { $0.rawValue }
    }

    /// Maps a dictionary with `RawRepresentable` keys into a dictionary indexed by raw keys, while simultaneously reconstructing values into a targeted `RawRepresentable` type.
    ///
    /// Goes from `[EnumKey: RawValue]` to `[RawKey: TargetedEnumValue]`.
    @inlinable
    func mapKeysToRawValuesAndCompactMapValuesFromRawValues<K: Hashable, V>(as type: V.Type) -> [K: V]
    where Key.RawValue == K, V: RawRepresentable, V.RawValue == Value {
        compactMapToDictionary { key, value in
            guard
                let value = V(rawValue: value)
            else { return nil }
            return (key.rawValue, value)
        }
    }

    /// Converts a dictionary with `RawRepresentable` keys and optional values into a non-optional dictionary indexed by raw keys.
    ///
    /// Goes from `[EnumKey: Value?]` to `[RawKey: Value]`.
    @inlinable
    func mapKeysToRawValuesAndUnwrapValues<K, V>() -> [K: V]
    where Key.RawValue == K, Value == Optional<V> {
        compactMapKeysAndValues { $0.rawValue }
    }

    /// Maps a dictionary with `RawRepresentable` keys and optional `RawRepresentable` values into a non-optional dictionary containing raw keys and raw values.
    ///
    /// Goes from `[EnumKey: EnumValue?]` to `[RawKey: RawValue]`.
    @inlinable
    func mapKeysAndCompactMapValuesToRawValues<K, V, W>() -> [K: V]
    where Key.RawValue == K, Value == Optional<W>, W: RawRepresentable, V == W.RawValue {
        compactMapToDictionary { key, value in
            guard let value else { return nil }
            return (key.rawValue, value.rawValue)
        }
    }

    /// Maps a dictionary with `RawRepresentable` keys and optional raw values into a non-optional dictionary containing raw keys and reconstructed targeted `RawRepresentable` values.
    ///
    /// Goes from `[EnumKey: RawValue?]` to `[RawKey: TargetedEnumValue]`.
    @inlinable
    func mapKeysToRawValuesAndCompactMapValuesFromRawValues<K, V, W>(as type: V.Type) -> [K: V]
    where Key.RawValue == K, Value == Optional<W>, V: RawRepresentable, V.RawValue == W {
        compactMapToDictionary { key, value in
            guard
                let value,
                let value = V(rawValue: value)
            else { return nil }
            return (key.rawValue, value)
        }
    }
}

public extension Dictionary where Value: RawRepresentable {
    /// Replaces `RawRepresentable` values with their underlying raw values.
    ///
    /// Goes from `[Key: EnumValue]` to `[Key: RawValue]`.
    @inlinable
    func mapValuesToRawValues<V>() -> [Key: V] where Value.RawValue == V {
        mapValues { $0.rawValue }
    }

    /// Replaces raw keys with their reconstructed `RawRepresentable` type, while simultaneously mapping values to their underlying raw representation.
    ///
    /// Goes from `[RawKey: EnumValue]` to `[TargetedEnumKey: RawValue]`.
    @inlinable
    func compactMapKeysFromRawValuesAndMapValuesToRawValues<K, V>(as type: K.Type) -> [K: V]
    where K: RawRepresentable, K.RawValue == Key, Value.RawValue == V {
        compactMapToDictionary { key, value in
            guard
                let key = K(rawValue: key)
            else { return nil }
            return (key, value.rawValue)
        }
    }
}

public extension Dictionary where Key: RawRepresentable, Value: RawRepresentable {
    /// Converts a dictionary where both keys and values are `RawRepresentable` into a representation made entirely of their raw equivalents.
    ///
    /// Goes from `[EnumKey: EnumValue]` to `[RawKey: RawValue]`.
    @inlinable
    func mapKeysAndValuesToRawValues<K: Hashable, V>() -> [K: V] where Key.RawValue == K, Value.RawValue == V {
        mapToDictionary { key, value in
            return (key.rawValue, value.rawValue)
        }
    }
}

public extension Dictionary {
    /// Reconstructs raw dictionary keys into a targeted `RawRepresentable` type, removing pairs that fail initialization.
    ///
    /// Goes from `[RawKey: Value]` to `[TargetedEnumKey: Value]`.
    @inlinable
    func compactMapKeysFromRawValues<K: Hashable>(as type: K.Type) -> [K: Value]
    where K: RawRepresentable, K.RawValue == Key {
        compactMapKeys { K(rawValue: $0) }
    }

    /// Reconstructs raw dictionary values into a targeted `RawRepresentable` type, removing pairs that fail initialization.
    ///
    /// Goes from `[Key: RawValue]` to `[Key: TargetedEnumValue]`.
    @inlinable
    func compactMapValuesFromRawValues<V>(as type: V.Type) -> [Key: V]
    where V: RawRepresentable, V.RawValue == Value {
        compactMapValues { V(rawValue: $0) }
    }

    /// Reconstructs both keys and values from their raw representations into targeted `RawRepresentable` types.
    ///
    /// Goes from `[RawKey: RawValue]` to `[TargetedEnumKey: TargetedEnumValue]`.
    @inlinable
    func compactMapKeysAndValuesFromRawValues<K: Hashable, V>(keys: K.Type, values: V.Type) -> [K: V]
    where K: RawRepresentable, K.RawValue == Key, V: RawRepresentable, V.RawValue == Value {
        compactMapToDictionary { key, value in
            guard
                let key = K(rawValue: key),
                let value = V(rawValue: value)
            else { return nil }
            return (key, value)
        }
    }
}

public extension Dictionary {
    /// Filters and strips out `nil` values from a dictionary, returning a clean non-optional mapping.
    ///
    /// Goes from `[Key: Value?]` to `[Key: Value]`.
    @inlinable
    func unwrapValues<V>() -> [Key: V] where Value == Optional<V> {
        compactMapValues()
    }

    /// Maps optional `RawRepresentable` values into their non-optional raw equivalents, removing any `nil` entries.
    ///
    /// Goes from `[Key: EnumValue?]` to `[Key: RawValue]`.
    @inlinable
    func compactMapValuesToRawValues<V, W>() -> [Key: V]
    where Value == Optional<W>, W: RawRepresentable, V == W.RawValue {
        compactMapValues { $0?.rawValue }
    }

    /// Maps optional raw values into their non-optional reconstructed `RawRepresentable` equivalents, removing any `nil` or initialization failures.
    ///
    /// Goes from `[Key: RawValue?]` to `[Key: TargetedEnumValue]`.
    @inlinable
    func compactMapValuesFromRawValues<V, W>(as type: V.Type) -> [Key: V]
    where Value == Optional<W>, V: RawRepresentable, V.RawValue == W {
        compactMapValues { value in
            guard let value else { return nil }
            return V(rawValue: value)
        }
    }

    /// Reconstructs raw keys into a targeted `RawRepresentable` type while filtering out any pairs with optional `nil` values.
    ///
    /// Goes from `[RawKey: Value?]` to `[TargetedEnumKey: Value]`.
    @inlinable
    func compactMapKeysFromRawValuesAndUnwrapValues<K, V>(as type: K.Type) -> [K: V]
    where K: RawRepresentable, K.RawValue == Key, Value == Optional<V> {
        compactMapKeysAndValues { K(rawValue: $0) }
    }

    /// Transforms raw keys into a targeted `RawRepresentable` type, and converts optional `RawRepresentable` values into their raw values, eliminating any `nil` occurrences.
    ///
    /// Goes from `[RawKey: EnumValue?]` to `[TargetedEnumKey: RawValue]`.
    @inlinable
    func compactMapKeysFromRawValuesAndValuesToRawValues<K, V, W>(as type: K.Type) -> [K: V]
    where K: RawRepresentable, K.RawValue == Key, Value == Optional<W>, W: RawRepresentable, V == W.RawValue {
        compactMapToDictionary { key, value in
            guard
                let key = K(rawValue: key),
                let value
            else { return nil }
            return (key, value.rawValue)
        }
    }

    /// Transforms raw keys into a targeted `RawRepresentable` type, and reconstructs optional raw values into another targeted `RawRepresentable` type, filtering out any `nil` steps along the way.
    ///
    /// Goes from `[RawKey: RawValue?]` to `[TargetedEnumKey: TargetedEnumValue]`.
    @inlinable
    func compactMapKeysAndValuesFromRawValues<K, V, W>(keys: K.Type, values: V.Type) -> [K: V]
    where K: RawRepresentable, K.RawValue == Key, Value == Optional<W>, V: RawRepresentable, V.RawValue == W {
        compactMapToDictionary { key, value in
            guard
                let key = K(rawValue: key),
                let value,
                let value = V(rawValue: value)
            else { return nil }
            return (key, value)
        }
    }
}
