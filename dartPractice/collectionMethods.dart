// Task 1: forEach
// Print every price like Price: ₹450.

// Task 2: where
// - Get only the prices below 1000 and print them.
// - Expected: [450, 120, 900]

// Task 3: map
// - Make every price 10% higher (p * 1.1) and print the result.
// - Expected (roughly): [495.0, 1650.0, 3850.0, 132.0, 3080.0, 990.0]

// Task 4: Use it on a List of Strings
// List<String> stocks = ['tcs', 'infy', 'itc', 'hdfcbank'];
// - Use map() to make them UPPERCASE. (Hint: you used .toUpperCase() in your shout function on Day 2!)
// - Use where() to keep only names longer than 3 letters. (Hint: .length)

// Task 5: Chain ⭐
// From prices, keep only prices above 1000, then turn each into '₹1500 💰', and print the result in one chain.
// - Expected: [₹1500 💰, ₹3500 💰, ₹2800 💰]

void main(){
  List<int> prices = [450, 1500, 3500, 120, 2800, 900];

  prices.forEach((p) => print('Price: ₹$p'));

  var lower = prices.where((p) => p<1000);
  print(lower.toList());

  var higher = prices.map((p) => (p*1.1).toStringAsFixed(1));
  print(higher.toList());

  List<String> stocks = ['tcs', 'infy', 'itc', 'hdfcbank'];
  var change = stocks.map((s) => s.toUpperCase());
  print(change.toList());

  var longer = stocks.where((s) => s.length>3);
  print(longer.toList());

  var chain = prices.where((p) => p>1000).map((p) => '₹$p 💰');
  print(chain.toList());

}