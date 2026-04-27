import 'package:journal/data/journal_entry_model.dart';

class JournalEntryStore {
  JournalEntryStore._();

  static  List<JournalEntryModel> _entries = [
    JournalEntryModel(
      "Building a BLE Device Scanner with Flutter",
      "Today I worked on designing and implementing a Bluetooth Low Energy (BLE) device scanner using Flutter. The goal was to detect nearby devices, read advertisement packets, and decode manufacturer-specific data into meaningful metrics like weight, impedance, and serial number. I started by structuring the scanning layer so that devices could be filtered based on their broadcast name and service data. This helped reduce noise from unrelated Bluetooth devices and ensured that only supported vendors were processed further. After filtering, I implemented a decoding logic that converts hexadecimal advertisement payloads into byte arrays, allowing me to extract specific indices corresponding to measurement values.\n\nOne challenge I faced was handling inconsistent advertisement data. Some devices broadcast incomplete payloads, which caused runtime exceptions when accessing list elements. To solve this, I added defensive checks before parsing values, ensuring that decoding only happens when sufficient bytes are available. I also added fallback logic for missing label and decimal metadata so that the UI remains stable even when the device sends partial information. Another improvement was creating vendor-specific decoding classes, allowing each manufacturer’s protocol to be implemented independently. This modular design makes it easier to support new devices in the future without modifying the core scanning logic.\n\nI then focused on building the UI layer. Each scanned device is displayed in a card showing parsed metrics such as weight, impedance, and timestamp. To keep updates smooth, I ensured that state updates occur only when new advertisement data arrives. This prevents unnecessary rebuilds and improves performance when scanning multiple devices simultaneously. I also generated unique identifiers for each scan entry using timestamps so that historical readings can be stored and referenced later.\n\nFinally, I tested the implementation using sample hex payloads and verified that the decoded values match expected measurements. The system now successfully converts raw BLE packets into structured journal entries, which can later be stored locally or synced to a backend. The architecture is now scalable, fault-tolerant, and ready for additional features such as data history, analytics, and export functionality.",
    ),
  ];

  static List<JournalEntryModel> get entries => _entries;

  static void addEntry(JournalEntryModel entry) {
    _entries.add(entry);
    print("adding entry");
  }

  static void removeEntry(String id) {
    _entries.removeWhere((e) => e.id == id);
  }

  static List<JournalEntryModel> searchEntry(String search) {
    return _entries
        .where((e) => e.title.toLowerCase().contains(search.toLowerCase()))
        .toList();
  }
}
