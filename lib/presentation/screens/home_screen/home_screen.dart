import 'package:flutter/material.dart';
import 'package:journal/data/journal_entry_model.dart';
import 'package:journal/presentation/screens/home_screen/widgets/item_card.dart';
import 'package:journal/presentation/screens/input_screen/input_screen.dart';

import '../../../data/journal_entry_store.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  void _addEntry(JournalEntryModel entry) {
    JournalEntryStore.addEntry(entry);
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).primaryColor,
        centerTitle: true,
        title: Text(
          "Journal Entries",
          style: TextStyle(
            color: Colors.white,
            fontWeight: .w600,
            fontSize: 32,
          ),
        ),
      ),
      backgroundColor: Colors.white,
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Navigator.of(context).push(
            MaterialPageRoute(
              builder: (context) => InputScreen(addEntry: _addEntry),
            ),
          );
        },
        backgroundColor: Theme.of(context).primaryColor,
        child: const Icon(Icons.add, color: Colors.white),
      ),
      body: SafeArea(
        child: ListView.builder(
          itemBuilder: (context, index) {
            return ItemCard(
              journalEntryModel: JournalEntryStore.entries[index],
              index: index,
            );
          },
          itemCount: JournalEntryStore.entries.length,
        ),
      ),
    );
  }
}
