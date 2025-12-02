import 'dart:convert';
import 'dart:io';

import 'package:advent_of_code/advent_of_code.dart' as advent_of_code;

const MAX_RANGE = 100;

void main(List<String> arguments) async {
  final file = File('input.txt');
  int count = 0;
  int currentVal = 50;

  try {
    Stream<String> lines = file
        .openRead()
        .transform(utf8.decoder)
        .transform(LineSplitter());

    await for (var line in lines) {
      if (line.isNotEmpty) {
        final String dir = line[0];
        final int? dist = int.tryParse(line.substring(1));

        if (dist == null) continue;

        final (val, crossing) = turn(currentVal, dir == 'L', dist);

        currentVal = val;
        count += crossing;
      }
    }

    print("Count: $count");
  } catch (e) {}
}

// value,crossing
(int, int) turn(int val, bool leftTurn, int distance) {
  int rawVal = val;

  if (leftTurn) {
    rawVal -= distance;
  } else {
    rawVal += distance;
  }

  int boxes = (rawVal / MAX_RANGE).floor();

  int crosses = (boxes - 0).abs();

  return (wrap(rawVal), crosses);
}

int wrap(int value) {
  return ((value % MAX_RANGE) + MAX_RANGE) % MAX_RANGE;
}
