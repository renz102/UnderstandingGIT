//1
 import 'dart:io'; //stands for stdin - input and stdout - output

// void main () {

    // stdout.write('Enter your name? ');

    // String? name = stdin.readLineSync(); //everytime you submit a data, its not empy even if its a white space, aslong as you declare that, that is the value

    // print('Helllo, $name');
// }

//2
// void main() {
    // stdout.write('Enter your name? ');

    // String? name = stdin.readLineSync();

    // if (name != null && name.isNotEmpty) {
        // print('Nice to meet you, $name');
    // } else {
        // print('You did not enter a valid name');
    // }
// }

//3 convert string to integer // will use a try excemption error
// void main () {
    // stdout.write('Enter a string: ');

    // String? input = stdin.readLineSync();

    // if (input != null) {
        // int number = int.parse(input);
        // print('You entered: $number');
    // } else {
        // print('no input received');
    // }
// }

//4
// void main() {
//     stdout.write('Enter your age: ');
//     String? ageInput = stdin.readLineSync();

//     if (ageInput != null) {
//         int? age = int.tryParse(ageInput);
//         if (age != null) {
//             print('You are $age years old');
//         }else {
//             print('Invalid age, please enter a number');
//         }
//     }else {
//         print('No inpout received');
//     }
// }

//5 doing doubles
// void main() {
//     stdout.write('Enter a decimal numero: ');
//     String? input = stdin.readLineSync();

//     if (input != null) {
//         double? value = double.tryParse(input);
//         if (value != null) {
//             print('You entered: $value');
        
//         }else {
//             print('That was not a valid decimal number');
//         }
//     }
// }

//6 added input addition, input two nubmers and add then
// void main() {
//     stdout.write('Enter a 1st number: ');
//     String? aInput = stdin.readLineSync();

//     stdout.write('Enter a 2nd number: ');
//     String? bInput = stdin.readLineSync();

//     if (aInput == null || bInput == null) {
//         print('Missing Input');
//         return;
//     }

//     double? a = double.tryParse(aInput);
//     double? b = double.tryParse(bInput);

//     if (a == null || b == null) {
//         print('Enter a valid number: ');
//         return;
//     }

//     double sum = a + b;
//     print('Sum = $sum');
// }

//7 operators
// void main() {
//     stdout.write('Enter a 1st number: ');
//     double? a = double.tryParse(stdin.readLineSync() ?? '');

//     stdout.write('Enter a 2nd number: ');
//     double? b = double.tryParse(stdin.readLineSync() ?? '');

//     if (a == null || b == null) {
//         print('Invalid Number');
//         return;
//     }

//     stdout.write('Choose an operate (+, -, *, /): ');
//     String? op = stdin.readLineSync();

//     if (op == '+') {
//         print('Result: ${a + b}');
//     } else if (op == '-') {
//         print('Result: ${a - b}');
//     } else if (op == '*') {
//         print('Result: ${a * b}');
//     } else if (op == '/') {
//         if (b == 0) {
//             print('Cannot divide by zero');
//         } else {
//             print('Result: ${a / b}');
//         } 
//     } else {
//         print('Unknown number');
//     }
// }

//8 comparison operator within the user input
// void main () {
//     stdout.write('Enter your age: ');
//     String? input = stdin.readLineSync();

//     int? age = int.tryParse(input ?? ' ');

//     if (age == null) {
//         print('Please enter a valid number');
//         return;
//     }

//     if (age >= 10 && age <= 120) {
//         print('You are eligible to vote');
//     } else if (age < 18 && age > 0) {
//         print('You are not yet eligible to vote');
//     } else {
//         print('Age value is not realistic');
//     }
// }

//9 assignment operator
// void main() {
//     stdout.write('Enter a string value: ');
//     double? value = double.tryParse(stdin.readLineSync() ?? ' ');

//     if (value == null) {
//         print('Invalid numbers');
//         return;
//     }

//     value += 10;
//     value *= 2;
//     value /= 10;
    
//     print('After operation, value = $value');
// }

//10 godsa nd collection
// void main() {
//     stdout.write('How many numbers will you enter: ');
//     int? count = int.tryParse(stdin.readLineSync() ?? '' );

//     if (count == null || count <= 0) {
//         print('Invalid Number');
//         return;
//     }

//     List<int> numbers = [];

//     for (int i = 0; i < count; i++) {
//         stdout.write('Enter a number ${i + 1}: ');
//         int? n = int.tryParse(stdin.readLineSync() ?? '' );

//         if (n == null) {
//             print('Invalid number, using 0');
//             n = 0;
//         }
//         numbers.add(n);
//     }

//     int sum = 0;
//     for (int n in numbers) {
//         sum += n;
//     }

//     double average = sum / numbers.length;
//     print('Sum: $sum');
//     print('Average: $average');
//     print('Numbers: $numbers');
// }

//11 swtich case
void main () {
    
    bool running = true;

    while(running) {
        print('\n====Simple Menu====');
        print('1. Greet user');
        print('2. Add two Numbers ');
        print('3. Exit');

        stdout.write('Choose an option: ');

        String? choice = stdin.readLineSync();

        switch(choice) {
            case '1':
            greetUser();
            break;

            case '2':
            addTwoNumbers();
            break;

            case '3':
            running = false;
            print('Goodbye!');
            break;

            default:
            print('Invalid Option');
        }
    } 
}

void greetUser() {
    stdout.write('Enter your name? ');

    String? name = stdin.readLineSync();

    if (name != null && name.isNotEmpty) {
        print('Nice to meet you, $name');
    } else {
        print('You did not enter a valid name');
    }

    stdout.write('How old are you $name? ');
    String? ageInput = stdin.readLineSync();

    if (ageInput != null) {
        int? age = int.tryParse(ageInput);
        if (age != null) {
            print('Hello $name, you are $age years old');
        }else {
            print('Invalid age, please enter a number');
        }
    }else {
        print('No inpout received');
    }
}

void addTwoNumbers() {
    stdout.write('Enter a 1st number: ');
    String? aInput = stdin.readLineSync();

    stdout.write('Enter a 2nd number: ');
    String? bInput = stdin.readLineSync();

    if (aInput == null || bInput == null) {
        print('Missing Input');
        return;
    }

    double? a = double.tryParse(aInput);
    double? b = double.tryParse(bInput);

    if (a == null || b == null) {
        print('Enter a valid number: ');
        return;
    }

    double sum = a + b;
    print('Sum = $sum');
}
