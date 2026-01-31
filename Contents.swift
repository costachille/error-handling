/*
 Домашнее задание по теме "Обработка ошибок":
 1. Функция verifyAge должна возвращать true, если пользователь совершеннолетний.
 2. Функция verifyAge должна выбрасывать ошибку, если пользователь не является совершеннолетним. Для этого потребуется определить собственный тип ошибок на основе типа Error.
 3. Перехват ошибки при вызове verifyAge внутри print не требуется.
 */

enum AgeError: Error {
    case minorUser(age: Int)
}

func verifyAge(_ age: UInt) throws -> Bool {
    guard age >= 18 else {
        throw AgeError.minorUser(age: Int(age))
    }
    
    return true
}

print(try verifyAge(20))
