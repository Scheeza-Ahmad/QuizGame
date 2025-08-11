import 'dart:math';
import 'dart:io';

void main() {
  var random = Random();
  var questions = [
    "What is the national language of Pakistan?",
    "What is the national bird of Pakistan?",
    "Who wrote the national anthem of Pakistan?",
    "Who is the national poet of Pakistan?",
    "Who was the founder of Pakistan?",
    "What is the national flower of Pakistan?",
    "What is the currency of Pakistan?",
    "Which city is known as the 'City of Lights'?",
    "Which city is the capital of Pakistan",
    "When did Pakistan become an independent country?",
  ];

  var answers = [
    "Urdu",
    "Markhor",
    "Hafeez Jalandhari",
    "Allama Iqbal",
    "Quaid e Azam",
    "Tulip",
    "Rupees",
    "Karachi",
    "Islamabad",
    "14 August 1947",
  ];

  int points = 0;
  int? option;
  print("Welcome to general knowledge quiz about Pakistan");

  do {
    print("\nChoose 1 to answer a question");
    print("Choose 2 to quit the game");
    option = int.parse(stdin.readLineSync()!);

    switch (option) {
      case 1:
        {
          int index = random.nextInt(questions.length);
          int attempts = 0;
          int maxAttempts = 2;

          print("\nThe question is: ${questions[index]}");

          bool correct = false;
          while (attempts < maxAttempts) {
            var result = stdin.readLineSync();

            if (result != null &&
                result.toLowerCase() == answers[index].toLowerCase()) {
              print(" Correct Answer!");
              points++;
              correct = true;
              break;
            } else {
              attempts++;
              if (attempts < maxAttempts) {
                print(" Wrong answer, try again!");
              }
            }
          }

          if (!correct) {
            print(
              " You couldn't guess it. The correct answer was: ${answers[index]}",
            );
          }

          print("Your total points: $points");
          break;
        }

      case 2:
        {
          print("\n Thanks for playing! Your final score: $points");
          break;
        }

      default:
        print("Invalid choice, try again!");
    }
  } while (option != 2);
}
