class Order{
  String stock;
  int qty;

  Order(this.stock, this.qty);

  void show(){
    print('Order: $qty $stock');
  }
}

class LimitOrder extends Order{
  double limitPrice;
  LimitOrder(super.stock, super.qty, this.limitPrice);

  @override
  void show() {
    print('Limit Order: $qty $stock at ₹$limitPrice');
  }
}

class StopLossOrder extends Order{
  double triggerPrice;
  StopLossOrder(super.stock, super.qty, this.triggerPrice);

  @override
  void show() {
    super.show();
    print('🛑 Stop-loss triggers at ₹$triggerPrice');
  }
}

void main(){
  Order o1 = Order('INFY', 10);
  LimitOrder o2 = LimitOrder('TCS', 5, 3500.0);
  StopLossOrder o3 = StopLossOrder('RELIANCE', 3, 432.0);

  o1.show();
  o2.show();
  o3.show();
  print(o2.stock);
}