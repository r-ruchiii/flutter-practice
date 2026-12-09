// Problem A: Named + default value
// Write buyStock with named parameters:
// - name (required)
// - qty (optional, defaults to 1)
//
// buyStock(name: 'TCS')            → Bought 1 share of TCS
// buyStock(name: 'TCS', qty: 10)   → Bought 10 share of TCS

// void buyStock({required String name, int qty = 1}) {
//   print('Bought $qty share of $name');
// }
//
// void main() {
//   buyStock(name: 'TCS');
//   buyStock(name: 'TCS', qty: 10);
// }


// Problem B: Arrow + returning a value
// Write an arrow function totalCost that takes price (double) and qty (int) and returns price × qty. Then print it:
// print(totalCost(250.5, 4));   → 1002.0
// Hint: the return type is double.

// double totalCost(double price, int qty) => price * qty;
//
// void main() {
//   print(totalCost(250.5, 4));   // 1002.0
// }


// Problem C: Use B inside A (bonus ⭐)
// Change buyStock to also take a required price, and use your totalCost function inside it:
// buyStock(name: 'TCS', price: 3500, qty: 2)   → Bought 2 share of TCS for ₹7000.0
// This is how real apps work: small functions get used inside bigger ones.

double totalCost(double price, int qty) => price * qty;

void buyStock({required String name, int qty = 1, required double price}) {
  double total = totalCost(price, qty);
  print('Bought $qty share of $name for $total');
}

void main() {
  buyStock(name: 'TCS', price: 3500, qty: 2);   // Bought 2 share of TCS for ₹7000.0
  buyStock(name: 'INFY', price: 1500);
}