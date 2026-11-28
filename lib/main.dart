import "package:flutter/material.dart";

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: "My First App",
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepOrange),
        useMaterial3: true,
      ),
      home: const ItemListScreen(),
    );
  }
}

class Item {
  final String title;
  final String subtitle;
  const Item(this.title, this.subtitle);
}

class ItemListScreen extends StatelessWidget {
  const ItemListScreen({super.key});

  final List<Item> items = const [
    Item("Wata fufu and Eru", "My traditional dish"),
    Item("Bugatti", "My faborite sport car"),
    Item("Football", "My favorite sport"),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("My Items")),
      body: ListView.builder(
        itemCount: items.length,
        itemBuilder: (context, index) {
          final item = items[index];
          return Card(
            child: ListTile(
              leading: const Icon(Icons.star),
              title: Text(item.title),
              subtitle: Text(item.subtitle),
            ),
          );
        },
      ),
    );
  }
}