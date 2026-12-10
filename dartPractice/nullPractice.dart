void showStock(String name, double? price, double? change){
    print('$name | ₹${price ?? '--'} | +${change ?? 0.0}%');
}

void placeOrder(String stock, double price, int? qty){
  if(qty == null){
    print('⚠️ Please enter quantity for $stock');
  }else{
    print( '✅ Order placed: $qty $stock for ₹${price*qty}');
  }
}

void main(){
  showStock('TCS', 3500.0, 1.2);    // TCS | ₹3500.0 | +1.2%
  showStock('INFY', null, 0.8);     // INFY | ₹-- | +0.8%
  showStock('ITC', 450.0, null);    // ITC | ₹450.0 | +0.0%
  showStock('WIPRO', null, null);

  placeOrder('TCS', 3500.0, 5);
  placeOrder('INFY', 1500.0, null);
}