import 'dart:io';

void main() {
  while (true) {
    print('\n===== Dart Calculator =====');
    print('1. Addition (+)');
    print('2. Subtraction (-)');
    print('3. Multiplication (*)');
    print('4. Division (/)');
    print('5. Modulus (%)');
    print('6. Exit');
    stdout.write('Select an option (1-6): ');
    String? choice = stdin.readLineSync();

    if (choice == '6') {
      print('Calculator closed. Have a nice day!');
      break;
    }

    double? num1 = _getNumber('Enter first number: ');
    double? num2 = _getNumber('Enter second number: ');

    if (num1 == null || num2 == null) {
      print('❌ Invalid number entered. Please try again.');
      continue;
    }

    switch (choice) {
      case '1':
        _showResult(num1 + num2);
        break;
      case '2':
        _showResult(num1 - num2);
        break;
      case '3':
        _showResult(num1 * num2);
        break;
      case '4':
        if (num2 == 0) {
          print('❌ Error: Cannot divide by zero.');
        } else {
          _showResult(num1 / num2);
        }
        break;
      case '5':
        if (num2 == 0) {
          print('❌ Error: Cannot perform modulus with zero.');
        } else {
          _showResult(num1 % num2);
        }
        break;
      default:
        print('❌ Invalid choice. Please select a valid option.');
    }
  }
}

double? _getNumber(String prompt) {
  stdout.write(prompt);
  return double.tryParse(stdin.readLineSync()!);
}

void _showResult(double result) {
  print('✅ Result: ${result.toStringAsFixed(2)}');
}
