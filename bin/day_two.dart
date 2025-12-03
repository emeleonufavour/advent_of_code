import 'dart:io';

void main(List<String> args) async {
  final file = File("2_input.txt");

  if (await file.exists()) {
    final String content = await file.readAsString();

    List<String> ranges = content
        .replaceAll(RegExp(r'\s+'), '')
        .split(',')
        .where((e) => e.isNotEmpty)
        .toList();

    int res = 0;
    for (final range in ranges) {
      final bounds = range.split("-");
      final count = invalidIDsInBoundary(bounds[0], bounds[1]);
      res += count;
    }
    print("Result: $res");
  } else {
    print("File does not exist");
  }
}

int invalidIDsInBoundary(String start, String end) {
  int count = 0;

  int? curr = int.tryParse(start);
  int? endInt = int.tryParse(end);

  if (curr == null || endInt == null) return 0;

  while (curr! <= endInt) {
    if (isValidID(curr.toString())) {
      count += curr;
    }
    curr++;
  }

  return count;
}

bool isValidID(String value) {
  if (value.isEmpty) return false;
  if (value[0] == "0") return false;

  String doubleString = (value + value);
  String concat = doubleString.substring(1, doubleString.length - 1);

  return concat.contains(value);
}
