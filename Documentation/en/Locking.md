# Locks

`Locking` provides exclusive locking and `withLock`. Implementations include `Mutex`, `NSLock` and `OSAllocatedUnfairLock<Void>`.

`RWLocking` provides read and write locking with `withReadLock` and `withWriteLock`. `RWLock` uses a POSIX read-write lock. With `OSAllocatedUnfairLock<Void>`, both modes acquire the same exclusive lock.

The `OSAllocatedUnfairLock<Void>` conformances are available on iOS 16, macOS 13, tvOS 16, and watchOS 9 or later.

`HasLock` and `HasRWLock` expose a lock from a class. `VoidLock` conforms to both locking protocols and performs no synchronization.
