// Task 1: Create and read
// Make a Map called portfolio (stock name → number of shares you own):
// TCS → 10, INFY → 25, ITC → 100
// - Print the whole map.
// - Print how many INFY shares you own.
// - Print what you get for 'WIPRO'. What do you see?
//
// Hint: shares are whole numbers, so what should the value type be?

// Task 2: Add, update, remove
// - You bought 50 WIPRO: add it.
// - You bought 5 more TCS, so TCS becomes 15: update it.
// - You sold all your ITC: remove it.
// - Print the map after each step.
//
// Expected final: {TCS: 15, INFY: 25, WIPRO: 50}

// Task 3: Loop
// Print every holding like this:
// TCS: 15 shares
// INFY: 25 shares
// WIPRO: 50 shares

// Task 4: Function + Map ⭐
// Write:
// void buyShares(Map<String, int> portfolio, String stock, int qty)
// - If you already own the stock, add qty to the existing number.
// - If it's new, add it with qty.
// - Print Now you own 20 TCS.
//
// Test both paths (you know this already 😉):
// buyShares(portfolio, 'TCS', 5);    // already owned → 15 + 5 = 20
// buyShares(portfolio, 'HDFC', 8);   // new → 8

void buyShares(Map<String, int> portfolio, String stock, int qty){
  if(portfolio.containsKey(stock)){
    int existingQty = portfolio[stock]!;
    qty += existingQty;
    portfolio[stock] = qty;
  }else{
    portfolio[stock] = qty;
  }
  print('Now you own ${portfolio[stock]} $stock.');
}

void main() {
  Map<String, int> portfolio = {
    'TCS': 12,
    'INFY': 3,
    'ITC': 8
  };

  buyShares(portfolio, 'TCS', 5);
  print(portfolio);
  buyShares(portfolio, 'HDFC', 8);

  print(portfolio);
  print(portfolio['INFY']);
  print(portfolio['WIPRO']);

  portfolio['WIPRO'] = 50;
  print(portfolio);
  portfolio['TCS'] = 15;
  print(portfolio);
  portfolio.remove('ITC');
  print(portfolio);

  for(var entry in portfolio.entries){
    print('${entry.key}: ${entry.value} shares');
  }

}

