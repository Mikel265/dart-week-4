import 'dart:io';
import 'dart:convert';

void main() async {
  print('=== String & Collection Utilities App ===\n');
  
  // Demonstrate string manipulation
  print('1. String Manipulation Examples:');
  demonstrateStringManipulation();
  
  print('\n---\n');
  
  // Demonstrate collections
  print('2. Collections Examples:');
  demonstrateCollections();
  
  print('\n---\n');
  
  // Demonstrate date/time operations
  print('3. Date/Time Operations:');
  demonstrateDateTimeOperations();
  
  print('\n---\n');
  
  // Main application
  print('4. Main Application (Enter "quit" to exit):');
  await runApp();
}

void demonstrateStringManipulation() {
  String originalText = 'Hello World';
  
  // Concatenation
  String concatenated = originalText + ' - Welcome to Dart!';
  print('Concatenation: $concatenated');
  
  // Interpolation
  String name = 'Dart Programmer';
  String interpolated = 'Hello, $name! Today is ${DateTime.now().year}';
  print('Interpolation: $interpolated');
  
  // Substring extraction
  String subStr = originalText.substring(0, 5);
  print('Substring (0-5): $subStr');
  
  // Case conversion
  print('Uppercase: ${originalText.toUpperCase()}');
  print('Lowercase: ${originalText.toLowerCase()}');
  
  // Reverse string
  String reversed = reverseString(originalText);
  print('Reversed: $reversed');
  
  // Length counting
  print('Length: ${originalText.length}');
}

String reverseString(String str) {
  return str.split('').reversed.join('');
}

void demonstrateCollections() {
  // Lists demonstration
  print('Lists:');
  List<String> fruits = ['apple', 'banana', 'orange'];
  fruits.add('grape');
  fruits.removeAt(0);
  print('Fruits list: $fruits');
  print('Iterating over list:');
  fruits.asMap().forEach((index, fruit) => print('  $index: $fruit'));
  
  // Sets demonstration
  print('\nSets:');
  Set<int> uniqueNumbers = {1, 2, 3, 2, 4, 3}; // Duplicates automatically removed
  uniqueNumbers.add(5);
  uniqueNumbers.remove(1);
  print('Unique numbers set: $uniqueNumbers');
  print('Set size: ${uniqueNumbers.length}');
  
  // Maps demonstration
  print('\nMaps:');
  Map<String, dynamic> userInfo = {
    'name': 'John Doe',
    'age': 30,
    'isStudent': false
  };
  userInfo['email'] = 'john@example.com';
  userInfo.remove('isStudent');
  print('User info map: $userInfo');
  print('Iterating over map:');
  userInfo.forEach((key, value) => print('  $key: $value'));
  
  // Use cases
  print('\nAppropriate Use Cases:');
  print('Lists: When order matters and duplicates are allowed (e.g., todo items)');
  print('Sets: When uniqueness matters (e.g., tags, unique visitors)');
  print('Maps: When key-value association is important (e.g., configuration, cache)');
}

void demonstrateDateTimeOperations() {
  // Current date/time
  DateTime now = DateTime.now();
  print('Current date/time: $now');
  
  // Formatting
  print('Formatted date: ${now.year}-${now.month.toString().padLeft(2, '0')}-${now.day.toString().padLeft(2, '0')}');
  print('Formatted time: ${now.hour}:${now.minute}:${now.second}');
  
  // Parsing
  DateTime parsedDate = DateTime.parse('2023-12-25 14:30:00');
  print('Parsed date: $parsedDate');
  
  // Date manipulation
  DateTime futureDate = now.add(Duration(days: 30));
  DateTime pastDate = now.subtract(Duration(days: 7));
  print('30 days from now: $futureDate');
  print('7 days ago: $pastDate');
  
  // Date difference calculation
  Duration difference = futureDate.difference(pastDate);
  print('Days between future and past date: ${difference.inDays} days');
}

Future<void> runApp() async {
  List<Map<String, dynamic>> entries = [];
  
  while (true) {
    stdout.write('Enter text (or "quit" to exit): ');
    String? input = stdin.readLineSync();
    
    if (input == null || input.toLowerCase() == 'quit') {
      break;
    }
    
    // Process the input with string manipulation
    Map<String, dynamic> processedEntry = processInput(input);
    entries.add(processedEntry);
    
    print('Processed: ${processedEntry['processedText']}');
    print('Stored in collection (total entries: ${entries.length})\n');
  }
  
  if (entries.isNotEmpty) {
    // Save to file with timestamp
    String filename = 'entries_${DateTime.now().millisecondsSinceEpoch}.txt';
    await saveEntriesToFile(entries, filename);
    
    // Show what was saved
    print('\nSaved entries to $filename');
    print('Sample of saved data:');
    for (var entry in entries.take(3)) {
      print('  ${entry['timestamp']}: ${entry['originalText']} -> ${entry['processedText']}');
    }
  } else {
    print('No entries to save.');
  }
}

Map<String, dynamic> processInput(String input) {
  // Apply various string manipulations
  String upperCase = input.toUpperCase();
  String lowerCase = input.toLowerCase();
  String reversed = reverseString(input);
  int length = input.length;
  
  // Combine transformations
  String processedText = '$upperCase | $lowerCase | $reversed | ($length chars)';
  
  // Return structured data
  return {
    'originalText': input,
    'processedText': processedText,
    'upperCase': upperCase,
    'lowerCase': lowerCase,
    'reversed': reversed,
    'length': length,
    'timestamp': DateTime.now().toIso8601String()
  };
}

Future<void> saveEntriesToFile(List<Map<String, dynamic>> entries, String filename) async {
  try {
    File file = File(filename);
    
    // Prepare data for writing
    StringBuffer buffer = StringBuffer();
    buffer.writeln('=== Text Processing Entries ===');
    buffer.writeln('Generated on: ${DateTime.now()}');
    buffer.writeln('Total entries: ${entries.length}\n');
    
    for (var entry in entries) {
      buffer.writeln('${entry['timestamp']}:');
      buffer.writeln('  Original: ${entry['originalText']}');
      buffer.writeln('  Processed: ${entry['processedText']}');
      buffer.writeln('  Details: Uppercase="${entry['upperCase']}", '
          'Lowercase="${entry['lowerCase']}", Reversed="${entry['reversed']}", '
          'Length=${entry['length']}');
      buffer.writeln('');
    }
    
    // Write to file
    await file.writeAsString(buffer.toString(), flush: true);
    print('Successfully wrote ${entries.length} entries to $filename');
    
  } catch (e) {
    print('Error writing to file: $e');
    
    // Try alternative approach
    try {
      File fallbackFile = File('fallback_$filename');
      String jsonData = jsonEncode(entries);
      await fallbackFile.writeAsString(jsonData, flush: true);
      print('Fallback: Wrote data as JSON to ${fallbackFile.path}');
    } catch (fallbackError) {
      print('Complete failure to write to file: $fallbackError');
    }
  }
}

// Additional utility functions to demonstrate file handling
Future<void> demonstrateFileHandling() async {
  print('\n5. File Handling Examples:');
  
  try {
    // Create a sample file with content
    File inputFile = File('sample_input.txt');
    await inputFile.writeAsString('This is line 1\nThis is line 2\nThis is line 3', flush: true);
    
    // Read content from file
    String content = await inputFile.readAsString();
    print('Read from file: $content');
    
    // Process content (string manipulation)
    List<String> lines = content.split('\n');
    List<String> processedLines = lines.map((line) => 
        '${line.toUpperCase()} (${line.length} chars)').toList();
    
    // Write processed content to new file
    File outputFile = File('sample_output.txt');
    await outputFile.writeAsString(processedLines.join('\n'), flush: true);
    print('Wrote processed content to ${outputFile.path}');
    
    // Clean up sample files
    await inputFile.delete();
    await outputFile.delete();
    print('Cleaned up sample files');
    
  } catch (e) {
    print('File operation error: $e');
  }
}