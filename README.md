# 🛒 Shopping List

Простое iOS-приложение для ведения списка покупок. Позволяет добавлять товары с указанием количества, отмечать их как купленные, редактировать количество и удалять — все данные сохраняются локально на устройстве.

## Возможности

- ➕ Добавление товара с названием и количеством
- ✅ Отметка товара как купленного (с сортировкой — некупленные товары всегда сверху)
- ✏️ Редактирование количества уже добавленного товара (свайп по строке)
- 🗑 Удаление товара (свайп по строке)

## Технологии и подходы

- **SwiftUI** — весь интерфейс
- **CoreData** — локальное хранение данных
- **MVVM** — архитектура: View → ViewModel → Manager → CoreData
- **Протоколы + Dependency Injection** — слой данных (`ShoppingManaging`) и ViewModel (`MainViewProtocol`) описаны через протоколы, что позволяет легко подменить реализацию (например, для тестов)
- **DTO (Data Transfer Object)** — View и ViewModel работают с чистой моделью `ShoppingDetailItem`, не завися от деталей CoreData (`NSManagedObject`)

## Архитектура проекта

```
App/                  — точка входа приложения
Core/
    Model/             — CoreData-класс ShoppingItem
    DTO/               — ShoppingDetailItem (чистая модель для UI)
    Protocols/         — ShoppingManaging — контракт слоя данных
    Managing/          — CoreDataManager — реализация работы с CoreData
Scene/
    MainView/
        View/          — экран со списком покупок
        ViewModel/      — MainViewModel
        Protocols/      — MainViewProtocol
```

## Как запустить

1. Открыть `ShoppinngList.xcodeproj` в Xcode 15+
2. Собрать и запустить на симуляторе iOS 17+ (`Cmd+R`)
