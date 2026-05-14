# Calculator App

A simple calculator app built with Flutter and organized using Clean Architecture.

## Project Structure

- `lib/main.dart`
  - Application entry point.
  - Initializes the UI and injects `CalculatorController`.

- `lib/core/theme/app_colors.dart`
  - Central theme colors for the app.

- `lib/features/calculator/domain/`
  - `entities/`
    - `calculator_state.dart`: Represents the calculator screen state.
    - `history_item.dart`: Represents a calculation history entry.
  - `repositories/`
    - `history_repository.dart`: Defines the history data contract.
  - `usecases/`
    - `calculate_expression_usecase.dart`: Evaluates calculator expressions.
    - `process_input_usecase.dart`: Handles calculator input events.
    - `history_usecases.dart`: Manages history operations.

- `lib/features/calculator/data/`
  - `datasources/history_local_data_source.dart`: Handles local database storage.
  - `repositories/history_repository_impl.dart`: Implements the history repository.

- `lib/features/calculator/presentation/`
  - `controllers/calculator_controller.dart`
    - Manages state and connects use cases to the UI.
  - `pages/calculator_page.dart`
    - Main calculator screen.
  - `widgets/calc_button.dart` and `history_card.dart`
    - Reusable UI components.

## Features

- Separation of UI and business logic.
- Clean Architecture structure for easier maintenance.
- Local history storage using `sqflite`.
- Tabbed interface with calculator and history views.

## Screenshots

To show app screenshots on GitHub, add them to the project and reference them in this README.

Example path:

- `assets/screenshots/home.jpg`
- `assets/screenshots/history.jpg`

Markdown example:

```md
![Calculator Home](assets/screenshots/home.jpg)

![Calculation History](assets/screenshots/history.jpg)
```


