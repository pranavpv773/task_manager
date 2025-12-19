** NB: ** For interview testing you can use **interview_section** branch. 

# Task Manager 🚀

A modern, lightweight Flutter application for managing daily tasks. This app demonstrates the implementation of **Local Persistence** using Hive and Reactive State Management using **Provider**.

## ✨ Features

* **Full CRUD Operations**: Create, Read, Update, and Delete tasks seamlessly.
* **Local Storage**: Powered by [Hive](https://www.google.com/search?q=https://pub.dev/packages/hive), a blazing fast key-value database written in pure Dart.
* **State Management**: Built with [Provider](https://pub.dev/packages/provider) for efficient and scalable state handling.
* **Real-time Search**: Filter tasks instantly (triggers after typing 3 or more characters).
* **Dynamic Greetings**: Smart header that changes (Good Morning/Afternoon/Evening) based on your device time.
* **Modern UI**: Clean design with status toggles and easy task editing.

## 🛠️ Tech Stack

* **Framework**: [Flutter](https://flutter.dev/)
* **Database**: [Hive](https://www.google.com/search?q=https://docs.hivedb.dev/) & [Hive Flutter](https://pub.dev/packages/hive_flutter)
* **State Management**: [Provider](https://pub.dev/packages/provider)
* **Code Generation**: [Build Runner](https://pub.dev/packages/build_runner) (for Hive Adapters)

## 📁 Project Structure


lib/
├── models/          # Hive Data Models (Task class)
├── view_models/     # Provider logic & Business logic
├── views/           # UI Screens and Widgets
└── main.dart        # App entry point & Hive initialization


## 🚀 Getting Started

### Prerequisites

* Flutter SDK (Latest Version)
* Android Studio / VS Code

### Installation

1. **Clone the repository**
git clone https://github.com/pranavpv773/task_manager.git
cd task_manager



2. **Install dependencies**

flutter pub get



3. **Generate Hive Adapters**
Since Hive uses code generation for custom objects, run the following command to generate `task.g.dart`:

flutter pub run build_runner build --delete-conflicting-outputs



4. **Run the app**

flutter run


## 📝 Usage

* **Add Task**: Click the Floating Action Button.
* **Search**: Start typing in the search bar. Filtering begins after 3 characters to ensure performance.
* **Update**: Tap a task to edit its title or use the checkbox to toggle completion.
* **Delete**: Swipe or click the delete icon to remove a task permanently from local storage.

## 🤝 Contributing

Contributions, issues, and feature requests are welcome! Feel free to check the [issues page](https://www.google.com/search?q=https://github.com/pranavpv773/task_manager/issues).

## 📄 License

This project is licensed under the MIT License - see the [LICENSE](https://www.google.com/search?q=LICENSE) file for details.

---

Developed by [Pranav PV](https://www.google.com/search?q=https://github.com/pranavpv773)
