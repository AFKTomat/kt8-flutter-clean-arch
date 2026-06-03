# KT8 — Flutter Clean Architecture + BLoC

Приложение «Задачи» (TODO) для задания KT8: демонстрация **чистой архитектуры** и **BLoC** во Flutter.

## Стек

| Слой | Технологии |
|------|------------|
| Presentation | `flutter_bloc`, Material 3 UI |
| Domain | Entities, Repository (abstract), Use Cases, `Either` + `Failure` |
| Data | Repository impl, Local DataSource, `SharedPreferences` |
| DI | `get_it` |

## Структура проекта

```
lib/
├── main.dart
├── injection_container.dart
├── core/
│   ├── error/          # Failures, Exceptions
│   └── usecases/       # Базовый UseCase
└── features/tasks/
    ├── domain/         # Entities, Repository, Use Cases
    ├── data/           # Models, DataSource, Repository impl
    └── presentation/   # BLoC, Pages, Widgets
```

## Запуск

```bash
flutter pub get
flutter run
```

## Тесты

```bash
flutter test
flutter analyze
```

## Функциональность

- Просмотр списка задач
- Добавление задачи
- Отметка выполненной (checkbox)
- Удаление (кнопка или свайп)
- Сохранение в локальное хранилище (`SharedPreferences`)

## Сдача задания

1. Создайте репозиторий на GitHub (или GitLab).
2. Загрузите код:

```bash
git init
git add .
git commit -m "KT8: Flutter Clean Architecture + BLoC"
git remote add origin <URL_вашего_репозитория>
git push -u origin main
```

3. Прикрепите ссылку на репозиторий в ответе на задание.
