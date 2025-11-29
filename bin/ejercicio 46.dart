import 'dart:io';

void main() {
  stdout.write("N: ");
  int n = int.parse(stdin.readLineSync()!);

  stdout.write("K: ");
  int k = int.parse(stdin.readLineSync()!);

  for (int i = n; i >= k; i--) {
    print(i);
  }
}
