# Locks

`Locking` provides exclusive locking and `withLock`. Implementations include `Mutex`, `NSLock` and `OSAllocatedUnfairLock<Void>`.

`RWLocking` provides read and write locking with `withReadLock` and `withWriteLock`. `RWLock` uses a POSIX read-write lock. With `OSAllocatedUnfairLock<Void>`, both modes acquire the same exclusive lock.

The `OSAllocatedUnfairLock<Void>` conformances are available on iOS 16, macOS 13, tvOS 16, and watchOS 9 or later.

`HasLock` and `HasRWLock` expose a lock from a class. `VoidLock` conforms to both locking protocols and performs no synchronization.

## Protect shared state

Read and write the protected value through the same lock. Keep these synchronous sections short. Avoid calling another method that acquires the same lock from inside a critical section. `VoidLock` is suitable only when the caller provides isolation or the code runs on one thread.

```swift
import Foundation
import SwanCore

final class SharedCounter: @unchecked Sendable {
    private let lock = RWLock()
    private var count = 0

    func increment() {
        lock.withWriteLock { self.count += 1 }
    }

    var value: Int {
        lock.withReadLock { self.count }
    }
}

let counter = SharedCounter()
counter.increment()
print(counter.value) // 1
```

## Use an exclusive lock

Use `withLock` when every operation needs exclusive access. If `lockIfAvailable()` succeeds, release the lock exactly once. `HasLock` and `HasRWLock` let types expose the lock they use for coordinating access.

```swift
import SwanCore

let lock = Mutex()
let result = lock.withLock { 42 }
if lock.lockIfAvailable() {
    defer { lock.unlock() }
    print(result)
}
```
