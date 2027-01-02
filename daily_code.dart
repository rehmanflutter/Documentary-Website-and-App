// Day 1 - Daily Code Push
// Date: 2026-11-06
void main() {
  print('Day 1: Daily Code Push started');
  greet('Abdul Rehman');
}

void greet(String name) {
  print('Hello, $name! Welcome to Day 1.');
}
// Day 2 - Add Day model
class Day {
  final int number;
  final String note;
  Day(this.number, this.note);
}
// Day 3 - List of days
final List<Day> days = [
  Day(1, 'Started daily code push'),
  Day(2, 'Added Day model'),
];

// Day 4 - Add addDay function
void addDay(int number, String note) {
  days.add(Day(number, note));
  print('Added Day $number: $note');
}

void addDay3() {
  addDay(3, 'Added list of days');
}

// Day 5 - Print all days
void printAll() {
  print('All days:');
  for (final day in days) {
    print('Day ${day.number}: ${day.note}');
  }
  print('Total days: ${days.length}');
}
// Day 6 - Find a day by number
Day? findDay(int number) {
  for (final day in days) {
    if (day.number == number) {
      return day;
    }
  }
  return null;
}
// Day 7 - Count total days logged
int countDays() {
  return days.length;
}

void printCount() {
  print('Total days logged: ${countDays()}');
}

// Day 8 - Remove a day by number
void removeDay(int number) {
  days.removeWhere((day) => day.number == number);
  print('Removed Day $number');
}

void removeDay7() {
  removeDay(7);
}

// Day 9 - Update a day's note
void updateDay(int number, String note) {
  final index = days.indexWhere((day) => day.number == number);
  if (index != -1) {
    days[index] = Day(number, note);
    print('Updated Day $number: $note');
  }
}

// Day 10 - Search days by keyword
List<Day> searchDays(String keyword) {
  return days
      .where((day) => day.note.toLowerCase().contains(keyword.toLowerCase()))
      .toList();
}

void printSearch(String keyword) {
  final results = searchDays(keyword);
  print('Found ${results.length} day(s) matching "$keyword"');
}

// Day 11 - Sort days by number
void sortDays() {
  days.sort((a, b) => a.number.compareTo(b.number));
  print('Days sorted by number');
}

void printLatest() {
  sortDays();
  print('Latest day: ${days.last.number}');
}
// Day 12 - Filter days by minimum number
List<Day> daysFrom(int minNumber) {
  return days.where((day) => day.number >= minNumber).toList();
}

void printDaysFrom(int minNumber) {
  for (final day in daysFrom(minNumber)) {
    print('Day ${day.number}: ${day.note}');
  }
}
// Day 13 - Check if a day exists
bool hasDay(int number) {
  return days.any((day) => day.number == number);
}

void printHasDay(int number) {
  print('Day $number exists: ${hasDay(number)}');
}

// Day 14 - Get a day's note by number
String? getDayNote(int number) {
  final day = findDay(number);
  return day?.note;
}

void printDayNote(int number) {
  print('Day $number note: ${getDayNote(number) ?? 'not found'}');
}

// Day 15 - List all day numbers
List<int> allDayNumbers() {
  return days.map((day) => day.number).toList();
}

void printDayNumbers() {
  print('Day numbers: ${allDayNumbers().join(', ')}');
}

// Day 16 - Get the latest logged day
Day? lastDay() {
  if (days.isEmpty) return null;
  sortDays();
  return days.last;
}

void printLastDay() {
  print('Latest day: ${lastDay()?.number ?? 'none'}');
}
// Day 17 - Get the earliest logged day
Day? firstDay() {
  if (days.isEmpty) return null;
  sortDays();
  return days.first;
}

void printFirstDay() {
  print('First day: ${firstDay()?.number ?? 'none'}');
}
// Day 18 - Count days matching a keyword
int countMatching(String keyword) {
    return searchDays(keyword).length;
}

void printCountMatching(String keyword) {
    print('Days matching "$keyword": ${countMatching(keyword)}');
}
// Day 19 - List all day notes
List<String> allDayNotes() {
  return days.map((day) => day.note).toList();
}

void printDayNotes() {
  for (final note in allDayNotes()) {
    print('- $note');
  }
}
// Day 20 - Summary of all days
String daySummary() {
    return days
            .map((day) => 'Day ${day.number}: ${day.note}')
            .join(' | ');
}

void printDaySummary() {
    print('Summary: ${daySummary()}');
}
// Day 21 - Clear all logged days
void clearDays() {
  days.clear();
  print('All days cleared');
}

void printDaysCleared() {
  clearDays();
  print('Days remaining: ${days.length}');
}
// Day 22 - Remove the latest logged day
void removeLastDay() {
  sortDays();
  print('Removed latest day: ${days.removeLast().number}');
}

void printRemoveLast() {
    removeLastDay();
  print('Days remaining: ${days.length}');
}

// Day 23 - Find the longest day note
String longestNote() {
  return days.fold('', (longest, day) =>
      day.note.length > longest.length ? day.note : longest);
}

void printLongestNote() {
  print('Longest note: ${longestNote()}');
}

// Day 24 - Find the shortest day note
String shortestNote() {
  if (days.isEmpty) return '';
  return days.fold(days.first.note, (shortest, day) =>
      day.note.length < shortest.length ? day.note : shortest);
}
void printShortestNote() {
  print('Shortest note: ${shortestNote()}');
}
// Day 25 - Average length of day notes
double averageNoteLength() {
  if (days.isEmpty) return 0;
  final total = days.fold(0, (sum, day) => sum + day.note.length);
  return total / days.length;
}

void printAverageNoteLength() {
  print('Average note length: ${averageNoteLength()}');
}
// Day 26 - Total characters in all day notes
int totalNoteCharacters() {
  return days.fold(0, (sum, day) => sum + day.note.length);
}

void printTotalNoteCharacters() {
  print('Total note characters: ${totalNoteCharacters()}');
}


// Day 27 - Count notes longer than a given length
int countLongNotes(int minLength) {
  return days.where((day) => day.note.length > minLength).length;
}

void printCountLongNotes(int minLength) {
  print('Notes longer than $minLength chars: ${countLongNotes(minLength)}');
}
// Day 28 - Count notes shorter than a given length
int countShortNotes(int maxLength) {
  return days.where((day) => day.note.length < maxLength).length;
}

void printCountShortNotes(int maxLength) {
  print('Notes shorter than $maxLength chars: ${countShortNotes(maxLength)}');
}
// Day 29 - Check if any note is longer than a given length
bool hasNoteLongerThan(int minLength) {
  return days.any((day) => day.note.length > minLength);
}

void printHasLongNote(int minLength) {
  print('Has note longer than $minLength chars: ${hasNoteLongerThan(minLength)}');
}
// Day 30 - Check if any note is shorter than a given length
bool hasNoteShorterThan(int maxLength) {
  return days.any((day) => day.note.length < maxLength);
}

void printHasShortNote(int maxLength) {
  print('Has note shorter than $maxLength chars: ${hasNoteShorterThan(maxLength)}');
}
// Day 31 - Check if all notes are longer than a given length
bool allNotesLongerThan(int minLength) {
  return days.every((day) => day.note.length > minLength);
}

void printAllNotesLongerThan(int minLength) {
  print('All notes longer than $minLength chars: ${allNotesLongerThan(minLength)}');
}

// Day 32 - Check if all notes are shorter than a given length
bool allNotesShorterThan(int maxLength) {
  return days.every((day) => day.note.length < maxLength);
}

void printAllNotesShorterThan(int maxLength) {
  print('All notes shorter than $maxLength chars: ${allNotesShorterThan(maxLength)}');
}

// Day 33 - First note longer than a given length
String? firstNoteLongerThan(int minLength) {
  for (final day in days) {
    if (day.note.length > minLength) return day.note;
  }
  return null;
}

void printFirstNoteLongerThan(int minLength) {
  print('First note longer than $minLength chars: ${firstNoteLongerThan(minLength) ?? 'none'}');
}

// Day 34 - First note shorter than a given length
String? firstNoteShorterThan(int maxLength) {
  for (final day in days) {
    if (day.note.length < maxLength) return day.note;
  }
  return null;
}

void printFirstNoteShorterThan(int maxLength) {
  print('First note shorter than $maxLength chars: ${firstNoteShorterThan(maxLength) ?? 'none'}');
}

// Day 35 - Last note longer than a given length
String? lastNoteLongerThan(int minLength) {
  String? result;
  for (final day in days) {
    if (day.note.length > minLength) result = day.note;
  }
  return result;
}

void printLastNoteLongerThan(int minLength) {
  print('Last note longer than $minLength chars: ${lastNoteLongerThan(minLength) ?? 'none'}');
}

// Day 36 - Last note shorter than a given length
String? lastNoteShorterThan(int maxLength) {
  String? result;
  for (final day in days) {
    if (day.note.length < maxLength) result = day.note;
  }
  return result;
}

void printLastNoteShorterThan(int maxLength) {
  print('Last note shorter than $maxLength chars: ${lastNoteShorterThan(maxLength) ?? 'none'}');
}

// Day 37 - List notes longer than a given length
List<String> notesLongerThan(int minLength) {
  return days.where((day) => day.note.length > minLength).map((day) => day.note).toList();
}

void printNotesLongerThan(int minLength) {
  print('Notes longer than $minLength chars: ${notesLongerThan(minLength).join(', ')}');
}

// Day 38 - List notes shorter than a given length
List<String> notesShorterThan(int maxLength) {
  return days.where((day) => day.note.length < maxLength).map((day) => day.note).toList();
}

void printNotesShorterThan(int maxLength) {
  print('Notes shorter than $maxLength chars: ${notesShorterThan(maxLength).join(', ')}');
}

// Day 39 - List notes equal to a given length
List<String> notesEqualToLength(int length) {
  return days.where((day) => day.note.length == length).map((day) => day.note).toList();
}

void printNotesEqualToLength(int length) {
  print('Notes equal to $length chars: ${notesEqualToLength(length).join(', ')}');
}

// Day 40 - Count notes equal to a given length
int countNotesEqualToLength(int length) {
  return days.where((day) => day.note.length == length).length;
}

void printCountNotesEqualToLength(int length) {
  print('Notes equal to $length chars: ${countNotesEqualToLength(length)}');
}

// Day 41 - Check if any note is equal to a given length
bool hasNoteEqualToLength(int length) {
  return days.any((day) => day.note.length == length);
}

void printHasNoteEqualToLength(int length) {
  print('Has note equal to $length chars: ${hasNoteEqualToLength(length)}');
}

// Day 42 - Check if all notes are equal to a given length
bool allNotesEqualToLength(int length) {
  return days.every((day) => day.note.length == length);
}

void printAllNotesEqualToLength(int length) {
  print('All notes equal to $length chars: ${allNotesEqualToLength(length)}');
}

// Day 43 - First note equal to a given length
String? firstNoteEqualToLength(int length) {
  final matches = notesEqualToLength(length);
  return matches.isEmpty ? null : matches.first;
}
void printFirstNoteEqualToLength(int length) {
  print('First note equal to $length chars: ${firstNoteEqualToLength(length) ?? 'none'}');
}

// Day 44 - Last note equal to a given length
String? lastNoteEqualToLength(int length) {
  final matches = notesEqualToLength(length);
  return matches.isEmpty ? null : matches.last;
}
void printLastNoteEqualToLength(int length) {
  print('Last note equal to $length chars: ${lastNoteEqualToLength(length) ?? 'none'}');
}

// Day 45 - List notes between two lengths
List<String> notesBetweenLengths(int minLength, int maxLength) {
  return days.where((day) => day.note.length >= minLength && day.note.length <= maxLength).map((day) => day.note).toList();
}

void printNotesBetweenLengths(int minLength, int maxLength) {
  print('Notes between $minLength and $maxLength chars: ${notesBetweenLengths(minLength, maxLength).join(', ')}');
}

// Day 46 - Count notes between two lengths
int countNotesBetweenLengths(int minLength, int maxLength) {
  return notesBetweenLengths(minLength, maxLength).length;
}

void printCountNotesBetweenLengths(int minLength, int maxLength) {
  print('Notes between $minLength and $maxLength chars: ${countNotesBetweenLengths(minLength, maxLength)}');
}

// Day 47 - Check if any note is between two lengths
bool hasNoteBetweenLengths(int minLength, int maxLength) {
  return days.any((day) => day.note.length >= minLength && day.note.length <= maxLength);
}

void printHasNoteBetweenLengths(int minLength, int maxLength) {
  print('Has note between $minLength and $maxLength chars: ${hasNoteBetweenLengths(minLength, maxLength)}');
}

// Day 48 - Check if all notes are between two lengths
bool allNotesBetweenLengths(int minLength, int maxLength) {
  return days.every((day) => day.note.length >= minLength && day.note.length <= maxLength);
}

void printAllNotesBetweenLengths(int minLength, int maxLength) {
  print('All notes between $minLength and $maxLength chars: ${allNotesBetweenLengths(minLength, maxLength)}');
}

// Day 49 - First note between two lengths
String? firstNoteBetweenLengths(int minLength, int maxLength) {
  final matches = notesBetweenLengths(minLength, maxLength);
  return matches.isEmpty ? null : matches.first;
}
void printFirstNoteBetweenLengths(int minLength, int maxLength) {
  print('First note between $minLength and $maxLength chars: ${firstNoteBetweenLengths(minLength, maxLength) ?? 'none'}');
}

// Day 50 - Last note between two lengths
String? lastNoteBetweenLengths(int minLength, int maxLength) {
  final matches = notesBetweenLengths(minLength, maxLength);
  return matches.isEmpty ? null : matches.last;
}
void printLastNoteBetweenLengths(int minLength, int maxLength) {
  print('Last note between $minLength and $maxLength chars: ${lastNoteBetweenLengths(minLength, maxLength) ?? 'none'}');
}

// Day 51 - List notes outside two lengths
List<String> notesOutsideLengths(int minLength, int maxLength) {
  return days.where((day) => day.note.length < minLength || day.note.length > maxLength).map((day) => day.note).toList();
}
void printNotesOutsideLengths(int minLength, int maxLength) {
  print('Notes outside $minLength and $maxLength chars: ${notesOutsideLengths(minLength, maxLength).join(', ')}');
}

// Day 52 - Count notes outside two lengths
int countNotesOutsideLengths(int minLength, int maxLength) {
  return notesOutsideLengths(minLength, maxLength).length;
}
void printCountNotesOutsideLengths(int minLength, int maxLength) {
  print('Notes outside $minLength and $maxLength chars: ${countNotesOutsideLengths(minLength, maxLength)}');
}

// Day 53 - Check if any note is outside two lengths
bool hasNoteOutsideLengths(int minLength, int maxLength) {
  return days.any((day) => day.note.length < minLength || day.note.length > maxLength);
}
void printHasNoteOutsideLengths(int minLength, int maxLength) {
  print('Has note outside $minLength and $maxLength chars: ${hasNoteOutsideLengths(minLength, maxLength)}');
}

// Day 54 - Check if all notes are outside two lengths
bool allNotesOutsideLengths(int minLength, int maxLength) {
  return days.every((day) => day.note.length < minLength || day.note.length > maxLength);
}
void printAllNotesOutsideLengths(int minLength, int maxLength) {
  print('All notes outside $minLength and $maxLength chars: ${allNotesOutsideLengths(minLength, maxLength)}');
}

// Day 55 - First note outside two lengths
String? firstNoteOutsideLengths(int minLength, int maxLength) {
  final matches = notesOutsideLengths(minLength, maxLength);
  return matches.isEmpty ? null : matches.first;
}
void printFirstNoteOutsideLengths(int minLength, int maxLength) {
  print('First note outside $minLength and $maxLength chars: ${firstNoteOutsideLengths(minLength, maxLength) ?? 'none'}');
}

// Day 56 - Last note outside two lengths
String? lastNoteOutsideLengths(int minLength, int maxLength) {
  final matches = notesOutsideLengths(minLength, maxLength);
  return matches.isEmpty ? null : matches.last;
}
void printLastNoteOutsideLengths(int minLength, int maxLength) {
  print('Last note outside $minLength and $maxLength chars: ${lastNoteOutsideLengths(minLength, maxLength) ?? 'none'}');
}

// Day 57 - List notes starting with a given prefix
List<String> notesStartingWith(String prefix) {
  return days.where((day) => day.note.toLowerCase().startsWith(prefix.toLowerCase())).map((day) => day.note).toList();
}
void printNotesStartingWith(String prefix) {
  print('Notes starting with "$prefix": ${notesStartingWith(prefix).join(', ')}');
}

// Day 58 - Count notes starting with a given prefix
int countNotesStartingWith(String prefix) {
  return notesStartingWith(prefix).length;
}
void printCountNotesStartingWith(String prefix) {
  print('Notes starting with "$prefix": ${countNotesStartingWith(prefix)}');
}

// Day 59 - Check if any note starts with a given prefix
bool hasNoteStartingWith(String prefix) {
  return days.any((day) => day.note.toLowerCase().startsWith(prefix.toLowerCase()));
}
void printHasNoteStartingWith(String prefix) {
  print('Has note starting with "$prefix": ${hasNoteStartingWith(prefix)}');
}
