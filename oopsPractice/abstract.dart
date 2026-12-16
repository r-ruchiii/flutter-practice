abstract class Investment{
  String name;
  Investment(this.name);

  double currentValue();

   void show(){
     print('$name: ₹${currentValue()}');
   }
}

 class Stock extends Investment{
  double price;
  int qty;

  Stock(super.name, this.price, this.qty);

  @override
  double currentValue() {
   return price*qty;
  }
}

 class MutualFunds extends Investment{
  double nav;
  double units;

  MutualFunds(super.name, this.nav, this.units);

  @override
  double currentValue() {
   return nav*units;
  }
}

void main(){
  Stock s = Stock('TCS', 3500.0, 10);
  MutualFunds m = MutualFunds('Nifty Index Fund', 150.0, 200.0);

  List<Investment> portfolio = [
    Stock('IDEA', 11, 5),
    Stock('INFY', 3500, 3),
    MutualFunds('NIFTY INDEX FUND', 150, 200)
  ];

  double totalPortfolioValue = 0.0;
  for(var p in portfolio){
    p.show();
    totalPortfolioValue += p.currentValue();
  }

  print('💼 Total portfolio: $totalPortfolioValue');

}
