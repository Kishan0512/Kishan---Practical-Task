void main() {
  List<int> input = [9, 7, 6, 5, 9, 3, 4, 4, 2];

  List<int> output = [];
  for (int i = 0; i < input.length; i++) {
    bool isExit = false;
    for (int j = 0; j < output.length; j++) {
      if (output[j] == input[i]) {
        isExit = true;
        break;
      }
    }
    if (!isExit) output.add(input[i]);
  }

  for (int i = 0; i < output.length - 1; i++) {
    bool notDone = false;
    for (int j = 0; j < output.length - i - 1; j++) {
      if (output[j] > output[j + 1]) {
        int value = output[j];
        output[j] = output[j + 1];
        output[j + 1] = value;
        notDone = true;
      }
    }
    if (!notDone) break;
  }

  print(output);
}
