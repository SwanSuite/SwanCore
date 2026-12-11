# Weak collections

Concurrent access to the same dictionary variable requires external synchronization, including lookups. The dictionary conforms to `Sendable` when `Value` conforms to `Sendable`.

`WeakDictionary<Key, Value>` holds object values weakly. A lookup returns `nil` for a released value and removes the stale entry. A lookup is mutating, so the dictionary must be declared with `var`. Assign `nil` or call `removeValue(forKey:)` to remove an entry explicitly.

`MapTable<Key, Value>` wraps `NSMapTable` for object keys and values. Its factory methods select strong or weak references for each side.

```swift
var objects = WeakDictionary<String, NSObject>()
let object = NSObject()
objects["item"] = object
let value = objects["item"]
```

## Track objects without extending their lifetime

Use `WeakReference` for one object, `WeakSet` for membership, and `WeakDictionary` for lookup by a value key. `WeakSet` uses value equality for hashable objects and identity for other objects. Its iterator snapshots the live members. Use `MapTable` when both keys and values are objects and you need to choose which side is weak.

## HashableWeakReference

Use `HashableWeakReference` when a `Set` or dictionary needs hashable wrappers without retaining the objects. The wrapper captures its hash at initialization. Live objects compare by their `Hashable` equality when available, otherwise by identity. After both objects are released, their wrappers compare by the captured hash and identity. Since equality can change when objects expire, use `WeakSet` when you only need weak membership with cleanup. When keeping wrappers in your own collection, remove expired entries explicitly.

```swift
import SwanCore

final class Listener {}

var listener: Listener? = Listener()
var references = Set<HashableWeakReference<Listener>>()

if let listener {
    references.insert(HashableWeakReference(listener))
    references.insert(HashableWeakReference(listener))
}
print(references.count) // 1

listener = nil
print(references.first?.wrapped == nil) // true
references = references.filter { $0.wrapped != nil }
print(references.isEmpty) // true
```

## WeakDictionary with value keys

The key stays in the dictionary until explicit removal or a lookup of the expired entry. Keep a strong reference elsewhere for as long as the value should be visible. Use `removeValue(forKey:)` or assign `nil` to delete a registration immediately.

```swift
import SwanCore

final class Document {}

var documents = WeakDictionary<String, Document>()
var document: Document? = Document()
documents["draft"] = document
print(documents["draft"] != nil) // true
document = nil
print(documents["draft"] == nil) // true

let published = Document()
documents["published"] = published
documents.removeValue(forKey: "published")
print(documents["published"] == nil) // true
```

## MapTable with object keys

Choose one of four factories. `strongToStrongObjects()` retains both sides. `weakToStrongObjects()` retains the value. `strongToWeakObjects()` retains the key. `weakToWeakObjects()` holds both sides weakly. Assign `nil` to remove one entry or call `clear()` to remove all entries. Coordinate concurrent access externally.

```swift
import Foundation
import SwanCore

final class Attachment: NSObject {}

let owner = NSObject()
let table = MapTable<NSObject, Attachment>.strongToWeakObjects()
autoreleasepool {
    let attachment = Attachment()
    table[owner] = attachment
    print(table[owner] != nil) // true
}
print(table[owner] == nil) // true

let retained = MapTable<NSObject, Attachment>.strongToStrongObjects()
retained[owner] = Attachment()
print(retained[owner] != nil) // true
retained[owner] = nil
retained.clear()
```

## WeakReference

Use a weak reference to access an object while something else owns it. Reading `wrapped` returns an optional. Unwrap it when you need to keep the object alive for an operation.

```swift
import SwanCore

final class Session {}
var session: Session? = Session()
let reference = WeakReference(session!)

print(reference.wrapped != nil) // true
session = nil
print(reference.wrapped == nil) // true
```

## WeakSet

Use a weak set for membership without retaining its members. An iterator holds a snapshot of live elements for the duration of iteration. `count` and `isEmpty` report live members. Insertion cleans up expired entries, and you can also call `removeDeallocated()` explicitly.

```swift
import SwanCore

final class Observer {
    let name: String
    init(_ name: String) { self.name = name }
}

var observers = WeakSet<Observer>()
let first = Observer("first")
let second = Observer("second")
var temporary: Observer? = Observer("temporary")

print(observers.insert(first).inserted) // true
print(observers.insert(first).inserted) // false
observers.insert(second)
if let temporary {
    observers.insert(temporary)
}

temporary = nil
print(observers.count) // 2
observers.removeDeallocated()
print(observers.map(\.name).sorted()) // ["first", "second"]

observers.remove(first)
print(observers.contains(first)) // false
observers.removeAll()
print(observers.isEmpty) // true
```
