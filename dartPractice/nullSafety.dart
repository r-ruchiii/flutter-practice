// Task 1: Nullable boxes
// String name = 'Ruchi';
// String? nickname;   // no value given
// - Print both. What does nickname print?
// - Now try name = null;. What error does Dart show? Read it, then delete that line.

// Task 2: ??
// - Print nickname ?? 'No nickname'.
// - Now give it a value, nickname = 'Ruchiii';, and print the same line again. What changed?

// Task 3: Map + ??
// Map<String, double> prices = {'TCS': 3500.0, 'INFY': 1500.0};
// Write a function:
// double getPrice(Map<String, double> prices, String stock)
// It returns the price, or 0.0 if the stock isn't in the map. Use ?? and make it one line (an arrow function, from Day 2!).
// print(getPrice(prices, 'TCS'));     // 3500.0
// print(getPrice(prices, 'WIPRO'));   // 0.0

// Task 4: See a ! crash on purpose 💥
// String? city;
// print(city!.length);
// Run it and read the error message. Remember it, because now you'll recognise it in Sentry! Then fix it using ?? so it prints 0 instead of crashing.
// Hint: (city ?? '').length

// Task 5: if check ⭐
// Write a function:
// void greetUser(String? name)
// - If name is not null, print Hello Ruchi! Your name has 5 letters.
// - If it is null, print Hello Guest!
//
// Use if (name != null), and don't use ! anywhere. Test both paths 😉:
// greetUser('Ruchi');
// greetUser(null);

double getPrice(Map<String, double> prices, String stock) => prices[stock] ?? 0.0;

void greetUser(String? name){
  if(name != null){
    print('Hello $name! Your name has ${name.length} letters.');
  }else{
    print('Hello Guest!');
  }
}

void main(){
  Map<String, double> prices = {'TCS': 3500.0, 'INFY': 1500.0};
  String name = 'Ruchiii';
  String? nickname;
  String? city;

  print(name);
  print(nickname);
  print(nickname ?? 'Aastha');
  nickname = 'Manya';
  print(nickname);

  print(getPrice(prices, 'TCS'));
  print(getPrice(prices, 'WIPRO'));

 // print(city!.length);
  print((city ?? '').length);
  print((city ?? 'india').length);

  greetUser('Ruchi');
  greetUser(null);
}