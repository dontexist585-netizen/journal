import 'dart:math';

class JournalEntryModel {
  late final String id;
  final String title;
  final String text;
  late final String timeStamp;

  JournalEntryModel(this.title, this.text) {
    id = DateTime.now().hashCode.toString();
    timeStamp = DateTime.now().toIso8601String();
  }
}
