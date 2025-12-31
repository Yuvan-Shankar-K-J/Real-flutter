# Simple Todo Application

A clean and intuitive todo application built with Flutter that allows users to manage their daily tasks efficiently. This application provides a simple yet powerful interface for creating, editing, completing, and deleting tasks.

## 📋 Table of Contents

- [Overview](#overview)
- [Features](#features)
- [Project Structure](#project-structure)
- [Installation](#installation)
- [Getting Started](#getting-started)
- [Architecture](#architecture)
- [File Structure](#file-structure)
- [Code Explanation](#-code-explanation)
- [Dependencies](#dependencies)
- [Usage](#usage)
- [Future Enhancements](#future-enhancements)
- [Contributing](#contributing)
- [License](#license)

## 🎯 Overview

Simple Todo is a Flutter-based mobile application designed to help users organize and manage their tasks. The app features a minimalist Material Design 3 interface with a blue color scheme, making it easy to use and visually appealing.

**Version:** 1.0.0+1  
**Flutter SDK:** ^3.10.4  
**Platform Support:** Android, iOS, Web, Windows, Linux, macOS

## ✨ Features

### Core Functionality

1. **Add Tasks**
   - Create new tasks with a simple text input field
   - Press Enter or tap the add button to create a task
   - Automatic input validation (empty tasks are not allowed)

2. **View Tasks**
   - Display all tasks in a scrollable list
   - Empty state message when no tasks exist
   - Visual feedback for completed tasks (strikethrough text and gray color)

3. **Complete/Uncomplete Tasks**
   - Toggle task completion status with a checkbox
   - Visual indication of completed tasks (strikethrough and gray text)

4. **Edit Tasks**
   - Edit existing tasks by tapping the edit icon
   - Opens a dialog with pre-filled task text
   - Preserves task completion status and creation date

5. **Delete Tasks**
   - Remove tasks permanently with the delete icon
   - Immediate removal from the list

### User Interface

- **Material Design 3** - Modern and clean UI following Material Design principles
- **Blue Color Scheme** - Consistent blue theme throughout the app
- **Responsive Layout** - Adapts to different screen sizes
- **Intuitive Icons** - Clear visual indicators for all actions
- **Empty State** - Helpful message when the task list is empty

## 📁 Project Structure

```
flutter_application_1/
├── lib/
│   ├── main.dart                 # Application entry point
│   ├── models/
│   │   └── todo.dart             # Todo data model
│   └── screens/
│       └── todo_list_screen.dart # Main todo list screen
├── test/
│   └── widget_test.dart          # Widget tests
├── android/                      # Android platform files
├── ios/                          # iOS platform files
├── web/                          # Web platform files
├── windows/                      # Windows platform files
├── linux/                        # Linux platform files
├── macos/                        # macOS platform files
├── pubspec.yaml                  # Project dependencies and configuration
├── pubspec.lock                  # Locked dependency versions
├── analysis_options.yaml         # Dart analyzer configuration
└── README.md                     # This file
```

## 🚀 Installation

### Prerequisites

Before you begin, ensure you have the following installed:

- **Flutter SDK** (version 3.10.4 or higher)
- **Dart SDK** (comes with Flutter)
- **Android Studio** (for Android development)
- **Xcode** (for iOS development, macOS only)
- **VS Code** or **Android Studio** (recommended IDEs)

### Setup Steps

1. **Clone or download the project**
   ```bash
   cd flutter_application_1
   ```

2. **Install dependencies**
   ```bash
   flutter pub get
   ```

3. **Verify Flutter installation**
   ```bash
   flutter doctor
   ```

4. **Check available devices**
   ```bash
   flutter devices
   ```

## 🏃 Getting Started

### Running the Application

1. **Run on connected device/emulator**
   ```bash
   flutter run
   ```

2. **Run on specific device**
   ```bash
   flutter run -d <device-id>
   ```

3. **Run in debug mode** (default)
   ```bash
   flutter run --debug
   ```

4. **Run in release mode**
   ```bash
   flutter run --release
   ```

### Building the Application

1. **Build APK for Android**
   ```bash
   flutter build apk
   ```

2. **Build iOS app** (macOS only)
   ```bash
   flutter build ios
   ```

3. **Build Web app**
   ```bash
   flutter build web
   ```

4. **Build Windows app**
   ```bash
   flutter build windows
   ```

## 🏗️ Architecture

### Application Architecture

The application follows a simple, clean architecture pattern:

```
┌─────────────────────────────────────┐
│         SimpleTodoApp               │
│      (MaterialApp Widget)            │
└──────────────┬──────────────────────┘
               │
               ▼
┌─────────────────────────────────────┐
│       TodoListScreen                 │
│    (StatefulWidget - Main UI)       │
│  - Manages todo list state          │
│  - Handles user interactions        │
│  - Displays todo items              │
└──────────────┬──────────────────────┘
               │
               ▼
┌─────────────────────────────────────┐
│          Todo Model                  │
│    (Data Class)                      │
│  - id: String                        │
│  - title: String                     │
│  - isCompleted: bool                 │
│  - createdAt: DateTime               │
└──────────────────────────────────────┘
```

### State Management

The application uses Flutter's built-in state management with `StatefulWidget` and `setState()`:

- **Local State**: All todo data is stored in the `_TodoListScreenState` class
- **State Updates**: Changes trigger `setState()` to rebuild the UI
- **Data Persistence**: Currently in-memory (data is lost on app restart)

## 📄 File Structure

### `lib/main.dart`

The application entry point that:

- Initializes the Flutter app
- Configures the MaterialApp with theme settings
- Sets up the home screen (TodoListScreen)
- Defines the app title and theme (blue Material Design 3)

**Key Components:**
- `SimpleTodoApp`: Root StatelessWidget
- MaterialApp configuration with blue theme
- Material 3 design enabled

### `lib/models/todo.dart`

The data model representing a todo item:

**Properties:**
- `id` (String): Unique identifier for the todo
- `title` (String): The task description
- `isCompleted` (bool): Completion status (default: false)
- `createdAt` (DateTime): Timestamp when the todo was created

**Constructors:**
- `Todo()`: Standard constructor that auto-generates `createdAt`
- `Todo.withCreatedAt()`: Constructor for preserving existing `createdAt` (used when editing)

**Methods:**
- `toggleComplete()`: Toggles the completion status of the todo

### `lib/screens/todo_list_screen.dart`

The main screen containing all UI and business logic:

**State Variables:**
- `_todos`: List of Todo objects
- `_controller`: TextEditingController for the input field

**Methods:**
- `_addTodo()`: Adds a new todo to the list
- `_toggleTodo(int index)`: Toggles completion status
- `_deleteTodo(int index)`: Removes a todo from the list
- `_editTodo(int index)`: Opens edit dialog and updates todo

**UI Components:**
- AppBar with "Simple Todo" title
- Text input field with add button
- Scrollable ListView of todos
- Empty state message
- ListTile for each todo with:
  - Checkbox for completion
  - Task title with conditional styling
  - Edit and delete action buttons

**User Interactions:**
- Text input with Enter key support
- Checkbox tap to toggle completion
- Edit icon to modify task
- Delete icon to remove task
- Dialog for editing tasks

## 💻 Code Explanation

This section provides a detailed, line-by-line explanation of all the code in the project.

### `lib/main.dart` - Complete Code Breakdown

```dart
import 'package:flutter/material.dart';
import 'screens/todo_list_screen.dart';
```

**Lines 1-2: Imports**
- `package:flutter/material.dart`: Imports Flutter's Material Design widgets and components
- `screens/todo_list_screen.dart`: Imports the TodoListScreen widget that will be the home screen

```dart
void main() {
  runApp(const SimpleTodoApp());
}
```

**Lines 4-6: Main Function**
- `void main()`: The entry point of every Dart/Flutter application
- `runApp()`: Takes a widget and makes it the root of the widget tree
- `const SimpleTodoApp()`: Creates a constant instance of the app widget (const optimizes performance)

```dart
class SimpleTodoApp extends StatelessWidget {
  const SimpleTodoApp({super.key});
```

**Lines 8-9: App Widget Class**
- `extends StatelessWidget`: A widget that doesn't need to maintain state (no internal state changes)
- `const SimpleTodoApp({super.key})`: Constructor with a key parameter passed to the parent class
- `super.key`: Used by Flutter to identify and preserve widget state during rebuilds

```dart
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
```

**Lines 11-13: Build Method**
- `@override`: Indicates this method overrides the parent class method
- `Widget build(BuildContext context)`: Required method that returns the widget tree
- `MaterialApp`: Root widget that provides Material Design theming and navigation

```dart
      title: 'Simple Todo',
      theme: ThemeData(
        primarySwatch: Colors.blue,
        useMaterial3: true,
      ),
```

**Lines 14-18: App Configuration**
- `title`: App name shown in task switcher and device settings
- `ThemeData`: Defines the app's visual theme
- `primarySwatch: Colors.blue`: Sets blue as the primary color (generates color shades)
- `useMaterial3: true`: Enables Material Design 3 (latest design system)

```dart
      home: const TodoListScreen(),
    );
  }
}
```

**Lines 19-22: Home Screen**
- `home`: The widget displayed when the app starts
- `const TodoListScreen()`: The main todo list screen (const for optimization)

---

### `lib/models/todo.dart` - Complete Code Breakdown

```dart
class Todo {
  String id;
  String title;
  bool isCompleted;
  DateTime createdAt;
```

**Lines 1-5: Class Declaration and Properties**
- `class Todo`: Defines the Todo data model class
- `String id`: Unique identifier (used as timestamp string)
- `String title`: The task text/description
- `bool isCompleted`: Completion status (false = pending, true = completed)
- `DateTime createdAt`: When the todo was created

```dart
  Todo({
    required this.id,
    required this.title,
    this.isCompleted = false,
  }) : createdAt = DateTime.now();
```

**Lines 7-11: Primary Constructor**
- `Todo({...})`: Named constructor with optional parameters
- `required this.id`: Makes id mandatory when creating a Todo
- `required this.title`: Makes title mandatory
- `this.isCompleted = false`: Optional parameter with default value of false
- `: createdAt = DateTime.now()`: Initializer list that sets createdAt to current time

**Why two constructors?** The primary constructor auto-generates `createdAt`, but when editing, we need to preserve the original creation date.

```dart
  Todo.withCreatedAt({
    required this.id,
    required this.title,
    this.isCompleted = false,
    required this.createdAt,
  });
```

**Lines 13-18: Named Constructor**
- `Todo.withCreatedAt`: Named constructor for preserving existing createdAt
- Used when editing a todo to maintain the original creation timestamp
- All parameters are the same except `createdAt` is required instead of auto-generated

```dart
  void toggleComplete() {
    isCompleted = !isCompleted;
  }
}
```

**Lines 20-22: Toggle Method**
- `void toggleComplete()`: Method that switches completion status
- `!isCompleted`: Logical NOT operator flips the boolean value
- This method is called when user taps the checkbox

---

### `lib/screens/todo_list_screen.dart` - Complete Code Breakdown

```dart
import 'package:flutter/material.dart';
import '../models/todo.dart';
```

**Lines 1-2: Imports**
- Material Design widgets for UI
- Todo model class for data structure

```dart
class TodoListScreen extends StatefulWidget {
  const TodoListScreen({super.key});

  @override
  State<TodoListScreen> createState() => _TodoListScreenState();
}
```

**Lines 4-9: StatefulWidget Declaration**
- `extends StatefulWidget`: Widget that can maintain mutable state
- `StatefulWidget` needs a separate `State` class to hold the state
- `createState()`: Returns the state object that manages this widget's state

```dart
class _TodoListScreenState extends State<TodoListScreen> {
  final List<Todo> _todos = [];
  final TextEditingController _controller = TextEditingController();
```

**Lines 11-13: State Class and Variables**
- `_TodoListScreenState`: Private state class (underscore = private in Dart)
- `List<Todo> _todos`: List storing all todo items (empty initially)
- `TextEditingController _controller`: Controller for the text input field
  - Allows reading/writing text field value programmatically
  - Used to get input text and clear the field

#### Adding Todos

```dart
  void _addTodo() {
    if (_controller.text.trim().isEmpty) return;
```

**Lines 15-16: Add Todo Method - Validation**
- `_addTodo()`: Private method (underscore prefix)
- `_controller.text`: Gets current text from input field
- `.trim()`: Removes leading/trailing whitespace
- `.isEmpty`: Checks if string is empty
- `return`: Exits early if input is empty (prevents adding blank todos)

```dart
    setState(() {
      _todos.add(Todo(
        id: DateTime.now().toString(),
        title: _controller.text.trim(),
      ));
    });
```

**Lines 18-23: Adding Todo to List**
- `setState()`: Tells Flutter to rebuild the UI (required for state changes)
- `_todos.add()`: Adds new Todo to the list
- `Todo(...)`: Creates new Todo instance
- `id: DateTime.now().toString()`: Uses current timestamp as unique ID
- `title: _controller.text.trim()`: Uses trimmed input text as title
- `isCompleted` defaults to false (from constructor)

```dart
    _controller.clear();
  }
```

**Lines 24-25: Clear Input**
- `_controller.clear()`: Empties the text field after adding
- Provides better UX (ready for next input)

#### Toggling Completion

```dart
  void _toggleTodo(int index) {
    setState(() {
      _todos[index].toggleComplete();
    });
  }
```

**Lines 27-31: Toggle Todo Method**
- `int index`: Position of todo in the list
- `_todos[index]`: Gets the specific Todo object
- `.toggleComplete()`: Calls the Todo model's toggle method
- `setState()`: Triggers UI rebuild to show updated checkbox state

#### Deleting Todos

```dart
  void _deleteTodo(int index) {
    setState(() {
      _todos.removeAt(index);
    });
  }
```

**Lines 33-37: Delete Todo Method**
- `_todos.removeAt(index)`: Removes todo at specified position
- `setState()`: Rebuilds UI to reflect removal

#### Editing Todos

```dart
  void _editTodo(int index) {
    final todo = _todos[index];
    _controller.text = todo.title;
```

**Lines 39-41: Edit Todo Method - Setup**
- Gets the todo to edit
- Pre-fills text controller with current todo title
- This allows user to see and modify existing text

```dart
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
```

**Lines 43-45: Show Edit Dialog**
- `showDialog()`: Displays a modal dialog overlay
- `context`: Current build context (needed for navigation)
- `builder`: Function that returns the dialog widget
- `AlertDialog`: Material Design dialog widget

```dart
        title: const Text('Edit Task'),
        content: TextField(
          controller: _controller,
          decoration: const InputDecoration(
            hintText: 'Enter task...',
            border: OutlineInputBorder(),
          ),
          autofocus: true,
        ),
```

**Lines 46-54: Dialog Content**
- `title`: Dialog header text
- `TextField`: Editable text input
- `controller: _controller`: Binds to our text controller (pre-filled)
- `decoration`: Visual styling (hint text, border)
- `autofocus: true`: Automatically focuses keyboard on dialog open

```dart
        actions: [
          TextButton(
            onPressed: () {
              _controller.clear();
              Navigator.of(context).pop();
            },
            child: const Text('Cancel'),
          ),
```

**Lines 55-62: Cancel Button**
- `actions`: Array of action buttons at bottom of dialog
- `TextButton`: Material button with text
- `onPressed`: Callback when button is tapped
- `_controller.clear()`: Clears the text field
- `Navigator.of(context).pop()`: Closes the dialog (returns to previous screen)

```dart
          TextButton(
            onPressed: () {
              if (_controller.text.trim().isNotEmpty) {
                setState(() {
                  _todos[index] = Todo.withCreatedAt(
                    id: todo.id,
                    title: _controller.text.trim(),
                    isCompleted: todo.isCompleted,
                    createdAt: todo.createdAt,
                  );
                });
                _controller.clear();
                Navigator.of(context).pop();
              }
            },
            child: const Text('Save'),
          ),
```

**Lines 63-78: Save Button**
- Validates input is not empty
- `setState()`: Updates the todo in the list
- `Todo.withCreatedAt()`: Creates new Todo preserving original id and createdAt
- Preserves `isCompleted` status (doesn't change completion when editing)
- Updates `title` with new text
- Clears controller and closes dialog

#### Building the UI

```dart
  @override
  Widget build(BuildContext context) {
    return Scaffold(
```

**Lines 85-87: Build Method**
- `build()`: Called whenever UI needs to be rebuilt
- `Scaffold`: Basic Material Design layout structure
  - Provides AppBar, body, and other standard components

```dart
      appBar: AppBar(
        title: const Text('Simple Todo'),
        backgroundColor: Colors.blue,
      ),
```

**Lines 88-91: App Bar**
- `AppBar`: Top navigation bar
- `title`: Text displayed in center
- `backgroundColor`: Sets blue background color

```dart
      body: Column(
        children: [
```

**Lines 92-93: Body Layout**
- `Column`: Vertical layout widget
- `children`: Array of widgets stacked vertically

```dart
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: Row(
              children: [
```

**Lines 94-97: Input Section**
- `Padding`: Adds space around child widget (16 pixels on all sides)
- `Row`: Horizontal layout for input field and button

```dart
                Expanded(
                  child: TextField(
                    controller: _controller,
                    decoration: const InputDecoration(
                      hintText: 'Enter a task...',
                      border: OutlineInputBorder(),
                    ),
                    onSubmitted: (_) => _addTodo(),
                  ),
                ),
```

**Lines 98-107: Text Input Field**
- `Expanded`: Makes TextField take available horizontal space
- `TextField`: Text input widget
- `controller: _controller`: Binds to our controller
- `decoration`: Visual styling (hint text, border style)
- `onSubmitted`: Callback when user presses Enter key
- `(_) => _addTodo()`: Arrow function that calls add method (parameter unused, so `_`)

```dart
                const SizedBox(width: 8),
                IconButton(
                  onPressed: _addTodo,
                  icon: const Icon(Icons.add),
                  style: IconButton.styleFrom(
                    backgroundColor: Colors.blue,
                    foregroundColor: Colors.white,
                  ),
                ),
```

**Lines 108-116: Add Button**
- `SizedBox(width: 8)`: Adds 8 pixels of horizontal spacing
- `IconButton`: Button with an icon
- `onPressed: _addTodo`: Calls add method when tapped
- `icon: Icon(Icons.add)`: Plus icon from Material Icons
- `style`: Customizes button appearance (blue background, white icon)

```dart
          Expanded(
            child: _todos.isEmpty
                ? const Center(
                    child: Text(
                      'No tasks yet. Add one above!',
                      style: TextStyle(fontSize: 18, color: Colors.grey),
                    ),
                  )
```

**Lines 120-127: Empty State**
- `Expanded`: Makes this section take remaining vertical space
- `_todos.isEmpty`: Checks if list is empty
- `? ... : ...`: Ternary operator (if-else in one line)
- `Center`: Centers the child widget
- Shows helpful message when no todos exist

```dart
                : ListView.builder(
                    itemCount: _todos.length,
                    itemBuilder: (context, index) {
                      final todo = _todos[index];
```

**Lines 128-131: Todo List**
- `ListView.builder`: Efficiently builds scrollable list
- `itemCount`: Number of items to display
- `itemBuilder`: Function that creates each list item
- `(context, index)`: Build context and item position
- `final todo = _todos[index]`: Gets the Todo at this position

```dart
                      return ListTile(
                        leading: Checkbox(
                          value: todo.isCompleted,
                          onChanged: (_) => _toggleTodo(index),
                        ),
```

**Lines 132-136: List Item - Checkbox**
- `ListTile`: Material Design list item widget
- `leading`: Widget at start of tile (left side)
- `Checkbox`: Toggle widget for completion status
- `value: todo.isCompleted`: Current checked state
- `onChanged`: Callback when checkbox is tapped
- `(_) => _toggleTodo(index)`: Toggles this specific todo

```dart
                        title: Text(
                          todo.title,
                          style: TextStyle(
                            decoration: todo.isCompleted
                                ? TextDecoration.lineThrough
                                : TextDecoration.none,
                            color: todo.isCompleted ? Colors.grey : Colors.black,
                          ),
                        ),
```

**Lines 137-145: List Item - Title**
- `title`: Main text of the list item
- `todo.title`: The task text
- `TextStyle`: Custom text styling
- `decoration`: Adds strikethrough if completed
- `color`: Gray if completed, black if pending
- Ternary operators conditionally apply styles

```dart
                        trailing: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            IconButton(
                              icon: const Icon(Icons.edit, color: Colors.blue),
                              onPressed: () => _editTodo(index),
                            ),
                            IconButton(
                              icon: const Icon(Icons.delete, color: Colors.red),
                              onPressed: () => _deleteTodo(index),
                            ),
                          ],
                        ),
```

**Lines 146-158: List Item - Action Buttons**
- `trailing`: Widget at end of tile (right side)
- `Row`: Horizontal layout for multiple buttons
- `mainAxisSize: MainAxisSize.min`: Row only takes needed space
- First `IconButton`: Edit button (blue pencil icon)
- Second `IconButton`: Delete button (red trash icon)
- Both call respective methods with the todo's index

```dart
                    },
                  ),
          ),
        ],
      ),
    );
  }
}
```

**Lines 159-167: Closing Widgets**
- Closes all the nested widgets and methods
- Proper indentation shows widget hierarchy

---

### Key Concepts Explained

#### State Management
- **StatefulWidget vs StatelessWidget**: 
  - `StatelessWidget`: No internal state (like SimpleTodoApp)
  - `StatefulWidget`: Has mutable state (like TodoListScreen)
  
- **setState()**: 
  - Required whenever you modify state variables
  - Tells Flutter to rebuild the widget tree
  - Without setState(), UI won't update even if data changes

#### Widget Tree
```
MaterialApp
  └── TodoListScreen (StatefulWidget)
      └── Scaffold
          ├── AppBar
          └── Column
              ├── Padding
              │   └── Row
              │       ├── Expanded → TextField
              │       └── IconButton
              └── Expanded
                  └── ListView.builder
                      └── ListTile (for each todo)
                          ├── Checkbox
                          ├── Text
                          └── Row → IconButtons
```

#### Data Flow
1. User types in TextField → stored in `_controller`
2. User taps Add → `_addTodo()` called
3. New Todo created → added to `_todos` list
4. `setState()` called → Flutter rebuilds UI
5. ListView.builder sees new item → displays it

#### Why const?
- `const` widgets are compile-time constants
- Flutter can optimize and reuse them
- Reduces memory usage and improves performance
- Use when widget doesn't depend on runtime values

## 📦 Dependencies

### Production Dependencies

- **flutter**: Flutter SDK
- **cupertino_icons**: ^1.0.8 - iOS-style icons
- **font_awesome_flutter**: ^10.1.0 - Font Awesome icons (currently unused after cleanup)

### Development Dependencies

- **flutter_test**: Flutter testing framework
- **flutter_lints**: ^6.0.0 - Recommended linting rules

### Note on Dependencies

The `font_awesome_flutter` package is included but not currently used in the codebase. You may remove it from `pubspec.yaml` if not needed, or keep it for future use.

## 💻 Usage

### Adding a Task

1. Type your task in the text field at the top
2. Press Enter or tap the blue "+" button
3. The task appears in the list below

### Completing a Task

1. Tap the checkbox next to any task
2. The task text becomes gray and strikethrough
3. Tap again to uncomplete

### Editing a Task

1. Tap the blue edit icon (pencil) next to a task
2. A dialog opens with the current task text
3. Modify the text as needed
4. Tap "Save" to update or "Cancel" to discard

### Deleting a Task

1. Tap the red delete icon (trash) next to a task
2. The task is immediately removed from the list

## 🔮 Future Enhancements

Potential features for future versions:

- [ ] **Data Persistence**: Save todos to local storage (SharedPreferences, Hive, or SQLite)
- [ ] **Categories/Tags**: Organize tasks by categories or tags
- [ ] **Due Dates**: Add deadlines and reminders for tasks
- [ ] **Priority Levels**: Mark tasks as high, medium, or low priority
- [ ] **Search Functionality**: Search through existing tasks
- [ ] **Filter Options**: Filter by completed, pending, or all tasks
- [ ] **Sort Options**: Sort by date, priority, or alphabetically
- [ ] **Dark Mode**: Support for dark theme
- [ ] **Animations**: Smooth transitions and animations
- [ ] **Undo/Redo**: Ability to undo deletions
- [ ] **Task Descriptions**: Add detailed descriptions to tasks
- [ ] **Cloud Sync**: Sync tasks across devices
- [ ] **Notifications**: Reminders for important tasks
- [ ] **Statistics**: View task completion statistics
- [ ] **Export/Import**: Export todos to JSON or CSV

## 🧪 Testing

The project includes a basic widget test file. To run tests:

```bash
flutter test
```

To run tests with coverage:

```bash
flutter test --coverage
```

## 🐛 Troubleshooting

### Common Issues

1. **"flutter: command not found"**
   - Ensure Flutter is installed and added to PATH
   - Run `flutter doctor` to verify installation

2. **"No devices found"**
   - Start an Android emulator or connect a physical device
   - Run `flutter devices` to see available devices

3. **Build errors**
   - Run `flutter clean` and then `flutter pub get`
   - Ensure all dependencies are properly installed

4. **Platform-specific issues**
   - For Android: Check `android/local.properties` for SDK path
   - For iOS: Ensure Xcode and CocoaPods are properly configured

## 📝 Code Style

The project follows Flutter and Dart style guidelines:

- Uses `analysis_options.yaml` for linting rules
- Follows Dart naming conventions (camelCase for variables, PascalCase for classes)
- Uses Material Design 3 components
- Implements proper widget lifecycle management

## 🤝 Contributing

Contributions are welcome! To contribute:

1. Fork the repository
2. Create a feature branch (`git checkout -b feature/amazing-feature`)
3. Commit your changes (`git commit -m 'Add some amazing feature'`)
4. Push to the branch (`git push origin feature/amazing-feature`)
5. Open a Pull Request

### Code Guidelines

- Follow Dart/Flutter style guidelines
- Write meaningful commit messages
- Add comments for complex logic
- Ensure code passes all linter checks
- Test your changes before submitting

## 📄 License

This project is private and not published to pub.dev. The `publish_to: 'none'` setting in `pubspec.yaml` prevents accidental publication.

## 👤 Author

Developed as a simple todo application for task management.

## 📞 Support

For issues, questions, or suggestions, please open an issue in the project repository.

---

**Happy Task Managing! 🎉**
