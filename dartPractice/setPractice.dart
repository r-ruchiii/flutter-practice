// Task 1: See duplicates disappear
// Create Set<String> watchlist = {'TCS', 'INFY'};
// - Add 'ITC', then add 'TCS' again.
// - Print the set. How many items does it have?
//
// Task 2: Check add()'s answer
// Print the result of watchlist.add('WIPRO') and of watchlist.add('INFY'). Which one is true and which is false, and why?
//
// Task 3: Clean a messy list
// An API sent this list with duplicates (as a QA, you've probably reported this bug before 😄):
// List<String> apiStocks = ['TCS', 'ITC', 'TCS', 'INFY', 'ITC', 'TCS'];
// - Print how many items it has.
// - Remove the duplicates using .toSet().
// - Print the clean result and its length.
//
// Task 4: Rewrite your function using a Set ⭐
// Rewrite addToWatchlist so it takes a Set<String> instead of a List<String>.
// Hint: since add() returns true or false, you can put it directly inside the if. You won't need contains() at all!
// if (watchlist.add(stock)) {
// // it was added
// } else {
// // it was already there
// }

void addToWatchlist(Set<String> watchlist, String stock){
  if(watchlist.add(stock)){
    print('Added $stock to watchlist');
  }else{
    print('$stock is already in watchlist');
  }
}



void main() {
  Set<String> watchlist = {'TCS', 'INFY'};

  addToWatchlist(watchlist, 'DIXON');
  addToWatchlist(watchlist, 'INFY');

  watchlist.add("ITC");
  watchlist.add("TCS");
  print(watchlist);
  print(watchlist.length);

  print(watchlist.add('WIPRO'));
  print(watchlist.add('INFY'));

  List<String> apiStocks = ['TCS', 'ITC', 'TCS', 'INFY', 'ITC', 'TCS'];
  print(apiStocks.length);
  Set<String> apiStocksSet = apiStocks.toSet();
  print(apiStocksSet);
  print(apiStocksSet.length);

}

