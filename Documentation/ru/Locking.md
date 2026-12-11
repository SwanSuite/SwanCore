# Блокировки

`Locking` предоставляет эксклюзивную блокировку и `withLock`. Реализации включают `Mutex`, `NSLock` и `OSAllocatedUnfairLock<Void>`.

`RWLocking` предоставляет блокировки чтения и записи с методами `withReadLock` и `withWriteLock`. `RWLock` использует POSIX-блокировку чтения и записи. У `OSAllocatedUnfairLock<Void>` оба режима используют одну эксклюзивную блокировку.

Соответствия протоколам для `OSAllocatedUnfairLock<Void>` доступны начиная с iOS 16, macOS 13, tvOS 16 и watchOS 9.

`HasLock` и `HasRWLock` предоставляют доступ к блокировке класса. `VoidLock` реализует оба протокола и не выполняет синхронизацию.

## Защита общего состояния

Чтение и запись защищённого значения должны использовать одну блокировку. Делайте синхронные участки короткими. Внутри критической секции избегайте вызовов методов, повторно захватывающих ту же блокировку. `VoidLock` подходит для однопоточного кода или при внешней изоляции.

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

## Эксклюзивная блокировка

Используйте `withLock`, когда каждой операции нужен эксклюзивный доступ. Если `lockIfAvailable()` вернул `true`, освободите блокировку ровно один раз. `HasLock` и `HasRWLock` позволяют типам предоставить блокировку для координации доступа.

```swift
import SwanCore

let lock = Mutex()
let result = lock.withLock { 42 }
if lock.lockIfAvailable() {
    defer { lock.unlock() }
    print(result)
}
```
