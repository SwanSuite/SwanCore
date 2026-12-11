# Блокировки

`Locking` предоставляет эксклюзивную блокировку и `withLock`. Реализации включают `Mutex`, `NSLock` и `OSAllocatedUnfairLock<Void>`.

`RWLocking` предоставляет блокировки чтения и записи с методами `withReadLock` и `withWriteLock`. `RWLock` использует POSIX-блокировку чтения и записи. У `OSAllocatedUnfairLock<Void>` оба режима используют одну эксклюзивную блокировку.

Соответствия протоколам для `OSAllocatedUnfairLock<Void>` доступны начиная с iOS 16, macOS 13, tvOS 16 и watchOS 9.

`HasLock` и `HasRWLock` предоставляют доступ к блокировке класса. `VoidLock` реализует оба протокола и не выполняет синхронизацию.
