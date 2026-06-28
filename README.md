# 📋 Task Manager Pro

A modern **offline-first Task Management application** built with Flutter using **Clean Architecture**, **BLoC**, and **SQLite**. The application helps users efficiently organize their daily tasks with a clean user interface, smooth animations, local data persistence, task categorization, filtering, drag-and-drop reordering, swipe-to-delete functionality, and dark/light theme support.

The project is designed with scalability and maintainability in mind by following a layered architecture, separating business logic from presentation and data layers. All task data is stored locally, allowing the application to work completely offline while providing a fast and responsive user experience.

---

# 🏗️ Architecture

The project follows **Clean Architecture** with **BLoC** state management to keep the application scalable, maintainable, and easy to extend.

```text
lib/
│
├── app_config/
│   ├── app_routes/
│   └── app_theme/
│
├── core/
│   ├── di/
│   ├── service/
│   ├── theme/
│   ├── utils/
│   └── widgets/
│
├── features/
│   ├── splash/
│   └── task/
│       ├── data/
│       ├── domain/
│       └── presentation/
│
└── main.dart
```

---

# 📚 Folder Structure

## app_config

Contains all application-level configuration.

* App Routing
* Route Names
* Theme Configuration
* App Colors
* Global Theme Settings

---

## core

The **core** module contains reusable components shared across the entire application.

### di

Handles Dependency Injection using **GetIt**.

### service

Contains common services used throughout the application.

Examples:

* SQLite Database Service
* Database Constants

### theme

Handles application theme management using **BLoC** with **GetStorage** for local persistence.

### utils

Contains reusable helper classes.

Examples:

* Date & Time Formatter
* Form Validations
* Category Configuration
* Common Utility Methods

### widgets

Contains reusable UI components shared across different features.

Examples:

* App Button
* App TextField
* Task Card
* Undo Snack bar
* Expandable FAB
* App Icon Button

These reusable widgets help maintain consistent UI and reduce duplicate code throughout the project.

---

## features

Each feature is organized independently using **Clean Architecture**.

Every feature contains its own:

* Data Layer
* Domain Layer
* Presentation Layer

This structure makes every feature modular, reusable, and easy to maintain.

---

## Splash Feature

Responsible for displaying the splash screen and initializing the application.

---

## Task Feature

The Task feature is divided into three layers.

### Data Layer

Responsible for local data management.

Contains:

* SQLite Data Sources
* Models
* Repository Implementations

---

### Domain Layer

Contains the application's business logic.

Includes:

* Entities
* Repository Interfaces
* Use Cases

The domain layer remains independent of Flutter and database implementations.

---

### Presentation Layer

Responsible for the user interface.

Contains:

* BLoC
* Screens
* Feature-specific Widgets

The UI remains reactive while all business logic is handled through BLoC.

---

# 🚀 State Management

The application uses **flutter_bloc** because it provides:

* Predictable state management
* Better separation of concerns
* Easy debugging
* Improved scalability
* Clean and maintainable architecture

---

# 💾 Local Storage

The project uses different storage solutions based on their responsibilities.

### SQLite

SQLite is used for storing application data including:

* Tasks
* Categories
* Task Status
* Due Dates
* Reminder Information
* Task Order
* Saved Filters

### GetStorage

GetStorage is used for lightweight application preferences.

Currently used for:

* Dark / Light Theme Preference

This allows the application theme to be restored immediately on startup without any visible delay.
