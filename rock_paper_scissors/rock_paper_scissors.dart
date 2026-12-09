import 'dart:io';
import 'dart:math';

void main() {
  int userScore = 0;
  int computerScore = 0;

  print('=== Rock Paper Scissors Game ===');
  print('r = Rock, p = Paper, s = Scissors');
  print('q = Quit Game');

  Random random = Random();

  while (true) {
    stdout.write('\nEnter your choice (r/p/s/q): ');
    String? userInput = stdin.readLineSync();

    if (userInput == null) {
      print('No Inputs, Please try again.');
      continue;
    }

    String userChoice = userInput.trim().toLowerCase();

    // quit condition

    if (userChoice == 'q') {
      print('Game Over! Thanks for playing ❤️ ❤️');
      break;
    }

    // valid input check

    if (userChoice != 'r' && userChoice != 'p' && userChoice != 's') {
      print('Invalid Input! Please choose from r/p/s/q only.');
      continue;
    }

    //computers choice
    List<String> options = ['r', 'p', 's'];
    String computerChoice = options[random.nextInt(3)];

    // user choice

    if (userChoice == 'r') {
      print('Your Choice: Rock');
    } else if (userChoice == 'p') {
      print('Your Choice: Paper');
    } else {
      print('Your Choice: Scissors');
    }

    if (computerChoice == 'r') {
      print('Computer Choice: Rock');
    } else if (computerChoice == 'p') {
      print('Computer Choice: Paper');
    } else {
      print('Computer Choice: Scissors');
    }

    if (userChoice == computerChoice) {
      print('Draw');
    } else if (userChoice == 'p' && computerChoice == 'r' ||
        userChoice == 'r' && computerChoice == 's' ||
        userChoice == 's' && computerChoice == 'p') {
      print('Yayey! You Won 🥳 🥳');
      userScore++;
    } else {
      print('Oops! Better luck next time 😔 😔');
      computerScore++;
    }

    print('Wins: $userScore , Lose: $computerScore');
  }

  print('Wins: $userScore , Lose: $computerScore');
}
