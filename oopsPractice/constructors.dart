// Task 1: Default value
// Write a class Order with:
// - stock (String), required
// - qty (int), required
// - type (String), default 'BUY'
//
// Add a method show() that prints BUY 10 TCS. Make 2 orders, one with type: 'SELL' and one without:
// SELL 5 INFY
// BUY 10 TCS

// Task 2: Nullable field
// Add limitPrice (double?) to Order. It's not required and has no default.
// Update show():
// - If limitPrice is null: BUY 10 TCS at MARKET
// - Otherwise: SELL 5 INFY at ₹1500.0
//
// Hint: you can do this in one line with ??, like showStock in the Day 5 practice. 😉

// Task 3: final
// Make stock final (an order's stock should never change).
// In main, try order1.stock = 'WIPRO';. Run it, read the error, then delete that line.
// Then try order1.qty = 20;. Does that work? Why?
//
// Task 4: Named constructor ⭐
// Add a named constructor Order.quickBuy(this.stock) that makes a BUY order of 1 share at MARKET.
// Order o3 = Order.quickBuy('ITC');
// o3.show();   // BUY 1 ITC at MARKET
// Hint: after the :, set qty and type. What about limitPrice? Does it need to be set? 🤔

// Task 5: fromMap ⭐⭐
// This Map came from the API:
// Map<String, dynamic> apiOrder = {'stock': 'HDFCBANK', 'qty': 3, 'type': 'SELL', 'limitPrice': 1650.0};
// Add Order.fromMap(Map<String, dynamic> map) and print:
// SELL 3 HDFCBANK at ₹1650.0
// QA test 🧪: now remove 'limitPrice' from the Map and run again. What prints? Is that correct

class Order{
  final String stock;
  int qty;
  String type;
  double? limitPrice;

  Order({required this.stock , required this.qty,  this.type = 'BUY', this.limitPrice});
  Order.quickBuy(this.stock) : qty = 6, type = 'BUY';

  Order.fromMap(Map<String, dynamic> map)
      : stock = map['stock'],
        qty = map['qty'],
        type = map['type'],
        limitPrice = map['limitPrice'];

  void show(){
    if(limitPrice != null) {
      print('$type $qty $stock at ₹$limitPrice');
    }else{
      print('$type $qty $stock at MARKET');
    }
  }
}

void main(){
  Order o1 = Order(stock: 'INFY', qty: 5, type: 'SELL', limitPrice: 1500.0);
  Order o2 = Order(stock: 'TCS', qty: 10);
  Order o3 = Order.quickBuy('RELIANCE');
  //o1.stock = 'WIPRO';
  o1.qty = 3;
  o1.show();
  o2.show();
  o3.show();

  Map<String, dynamic> apiOrder = {'stock': 'HDFCBANK', 'qty': 3, 'type': 'SELL', 'limitPrice': 1650.0};
  Order a = Order.fromMap(apiOrder);
  a.show();
}