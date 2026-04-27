import 'dart:convert'; // Import for JSON decoding
import 'package:flutter/material.dart'; // Import for Flutter UI components
import 'package:flutter/services.dart'; // Import for rootBundle to load assets

// Main entry point of the app
void main() {
  runApp(MyApp());
}

// Root widget of the application
class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter JSON Demo', // Title of the app
      theme: ThemeData(
        primarySwatch: Colors.blue, // Theme color
      ),
      home: MyHomePage(), // Home page widget
    );
  }
}

// Home page widget, stateful to manage state
class MyHomePage extends StatefulWidget {
  @override
  _MyHomePageState createState() => _MyHomePageState();
}

// State class for MyHomePage
class _MyHomePageState extends State<MyHomePage> {
  // Future to hold the parsed JSON items loaded from assets
  Future<List<dynamic>>? itemsFuture;

  // Flag to toggle between ListView and GridView
  bool isListView = true;

  @override
  void initState() {
    super.initState();
    // Load the JSON data from assets
    itemsFuture = loadItems();
  }

  // Method to load and parse JSON from assets
  Future<List<dynamic>> loadItems() async {
    // Load the JSON string from the asset file
    String jsonString = await rootBundle.loadString('assets/json/data.json');
    // Parse the JSON string into a Dart list
    return json.decode(jsonString);
  }

  // Method to refresh the JSON data by triggering a new fetch
  void refreshData() {
    setState(() {
      // Reassign itemsFuture to trigger FutureBuilder to reload the data
      itemsFuture = loadItems();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('JSON Data Display'), // App bar title
        actions: [
          // Refresh button in the AppBar
          IconButton(
            icon: Icon(Icons.refresh), // Refresh icon
            onPressed: refreshData, // Call refreshData when pressed
            tooltip: 'Refresh data', // Tooltip on hover
          ),
        ],
      ),
      body: FutureBuilder<List<dynamic>>(
        future: itemsFuture, // The future to wait for
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            // Show loading indicator while data is loading
            return Center(child: CircularProgressIndicator());
          } else if (snapshot.hasError) {
            // Show error message if loading failed
            return Center(child: Text('Error loading data'));
          } else if (snapshot.hasData) {
            // Data loaded successfully, build the view
            List<dynamic> items = snapshot.data!;
            return isListView ? _buildListView(items) : _buildGridView(items);
          } else {
            // No data
            return Center(child: Text('No data'));
          }
        },
      ), // Conditionally build ListView or GridView
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          setState(() {
            isListView = !isListView; // Toggle the view
          });
        },
        child: Icon(isListView ? Icons.grid_view : Icons.list), // Icon changes based on current view
      ),
    );
  }

  // Method to build the ListView
  Widget _buildListView(List<dynamic> items) {
    return ListView.builder(
      itemCount: items.length, // Number of items in the list
      itemBuilder: (context, index) {
        // Build each list item
        return ListTile(
          title: Text(items[index]['name']), // Display item name
          subtitle: Text(items[index]['description']), // Display item description
        );
      },
    );
  }

  // Method to build the GridView
  Widget _buildGridView(List<dynamic> items) {
    return GridView.builder(
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2, // Number of columns
        crossAxisSpacing: 10.0, // Spacing between columns
        mainAxisSpacing: 10.0, // Spacing between rows
      ),
      itemCount: items.length,
      itemBuilder: (context, index) {
        return Card(
          child: Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(items[index]['name'], style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)), // Item name
                SizedBox(height: 8),
                Text(items[index]['description'], textAlign: TextAlign.center), // Item description
              ],
            ),
          ),
        );
      },
    );
  }
}