# MeetUp — полный iOS проект (SwiftUI, Feature-First)

## Как запустить
1. Распакуй ZIP в отдельную папку. Не копируй файлы в старый `MyApp`.
2. Открой `MeetUp.xcodeproj` двойным нажатием в Xcode.
3. Вверху выбери схему `MeetUp` и установленный iPhone Simulator.
4. Нажми `Cmd+B`, затем `Cmd+R`.
5. При запуске на физическом устройстве в Signing & Capabilities выбери свою Team и поменяй Bundle Identifier.

В проекте **один** `@main` (`App/MeetUpApp.swift`), 35 Swift-файлов, все файлы зарегистрированы в target MeetUp.
Минимальная версия iOS: 17.0.

## Что сохранено
- Home, Events, Friends, Profile и Calendar
- Добавление, редактирование, удаление событий
- Категории, статусы, участники, чек-листы задач
- Расходы и расчёт равной доли на человека (PLN)
- Голосования с произвольным количеством вариантов (минимум два), один голос на участника, изменение голоса, результаты и ничья
- Локальные уведомления и сохранение данных на одном устройстве через UserDefaults
- Цветной розово-бирюзово-лавандовый дизайн
- Feature-First + ViewModels/Services + комментарии на польском (`MARK:`)

## Что исправлено относительно Stage 5
- `TaskService.swift`: подключен SwiftUI, чтобы работал `remove(atOffsets:)`.
- `EventDetailView.swift`: большие блоки вынесены в `EventTasksSection`, `EventPollsSection` и `EventExpensesSection` для более простой компиляции и чистой архитектуры.
- В ZIP есть настоящий файл Xcode-проекта, не только папка отдельных Swift-файлов.

## Важное
Код проверен на уровне синтаксиса Swift, а модели и алгоритмы — на уровне проверки типов с компилятором Swift под Linux. Файл `.xcodeproj` прошёл проверку формата. Полная сборка iOS в Xcode/macOS здесь недоступна, поэтому не утверждаем, что запуск на iPhone проверен.

Если ранее у тебя были встречи в приложении MyApp, они не обязательно появятся автоматически в отдельном MeetUp, поскольку это другой bundle identifier. Старую копию MyApp сохрани.

## Что показывать преподавателю
- `Core/Storage/EventStore.swift` — zapis danych
- `Features/Expenses/ExpenseCalculator.swift` — obliczanie wydatków
- `Features/Tasks/TaskService.swift` — operacje na zadaniach
- `Features/Voting/PollEditorViewModel.swift` — dynamiczne opcje i walidacja
- `Features/Voting/MeetingPoll.swift` — głosy i remis
- `Features/Voting/VotingService.swift` — procenty i operacje
- `Features/Calendar/CalendarViewModel.swift` — logika kalendarza
- `Features/Reminders/ReminderService.swift` — powiadomienia iOS
- `Core/DesignSystem/AppTheme.swift` — wspólna paleta kolorów

Zobacz także `QA_CHECKLIST.md`.
