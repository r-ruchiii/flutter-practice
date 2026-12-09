// Task 1: Create and read
// Make a list called watchlist with 'TCS', 'INFY', 'HDFCBANK'. Print:
// - The whole list
// - The first stock, using an index
// - How many stocks there are

// Task 2: Add and remove
// Using the same list:
// - Add 'RELIANCE' at the end
// - Add 'ITC' at the start
// - Remove 'INFY'
// - Print the list after each step, so you can see what changed
//
// Expected final list: [ITC, TCS, HDFCBANK, RELIANCE]

// Task 3: Loop
// Print every stock like this:
// ⭐ ITC
// ⭐ TCS
// ⭐ HDFCBANK
// ⭐ RELIANCE

// Task 4: Combine with Day 2 ⭐
// Write a function:
// void addToWatchlist(List<String> list, String stock)
// - If the stock is already in the list, print TCS is already in watchlist.
// - Otherwise, add it and print Added ITC to watchlist.
//
// Hint: use contains() with an if.

void addToWatchlist(List<String> watchlist, String stock){
  if(watchlist.contains(stock)){
    print('$stock is already in watchlist');
  }else{
    watchlist.add(stock);
    print('Added $stock to watchlist');
  }
}

void main(){

  List<String> watchlist = ['TCS', 'INFY', 'HDFCBANK'];

  addToWatchlist(watchlist, 'DIXON');
  addToWatchlist(watchlist, 'INFY');

  print(watchlist);
  print(watchlist[0]);
  print(watchlist.length);

  watchlist.add('RELIANCE');
  print(watchlist);
  watchlist.insert(0, 'ITC');
  print(watchlist);
  watchlist.remove('INFY');

  print(watchlist);

  for(String stock in watchlist){
    print('⭐ $stock');
  }
}


