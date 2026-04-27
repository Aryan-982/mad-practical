# Flutter JSON Display App

This is a simple Flutter application that demonstrates parsing JSON data and displaying it in a ListView or GridView.

## App Flow

1. **Entry Point**: The app starts at `main()` in `lib/main.dart`, which calls `runApp(MyApp())`.

2. **Root Widget**: `MyApp` is a `StatelessWidget` that sets up the `MaterialApp` with a title, theme, and home page set to `MyHomePage()`.

3. **Home Page Widget**: `MyHomePage` is a `StatefulWidget` that manages the state of the parsed JSON data and the view mode (ListView or GridView).

4. **Initialization**: In the `_MyHomePageState` class, the `initState()` method sets up a future to load the JSON data from `assets/json/data.json` using `rootBundle.loadString()` and parse it with `json.decode()`.

5. **UI Building**: The `build()` method returns a `Scaffold` with an `AppBar` (which includes a refresh button), a `body` wrapped in `FutureBuilder` to handle asynchronous loading, and a `FloatingActionButton` to toggle the view. While loading, a `CircularProgressIndicator` is shown.

6. **Data Refresh**: The refresh button (↻ icon) in the AppBar allows users to manually reload the JSON data from the asset file. Clicking it triggers `refreshData()` which updates `itemsFuture`, causing the `FutureBuilder` to re-fetch and re-render the data.

7. **View Toggle**: Pressing the floating action button toggles `isListView` and rebuilds the UI to switch between ListView and GridView.

8. **ListView Rendering**: `_buildListView()` uses `ListView.builder` to create a scrollable list. For each index, it builds a `ListTile` displaying the `name` as title and `description` as subtitle.

9. **GridView Rendering**: `_buildGridView()` uses `GridView.builder` with a 2-column grid. Each item is a `Card` containing the `name` and `description` centered in the card.

## Features

- Parses JSON data from `assets/json/data.json`.
- Displays the data in either a ListView or GridView.
- Toggle between views using the floating action button (bottom-right).
- Refresh button (↻) in the app bar to manually reload JSON data from the asset file.
- Well-commented code for easy understanding.

## Running the App

1. Ensure Flutter is installed and set up.
2. Navigate to the project directory: `cd fluttermini`
3. Run `flutter pub get` to install dependencies.
4. Run `flutter run` to start the app on a connected device or emulator.

## JSON Data Location

The JSON data is stored in `assets/json/data.json`. This file contains the array of items to be displayed.

To modify the data, edit `assets/json/data.json` directly. The app loads this file at startup using Flutter's asset system.