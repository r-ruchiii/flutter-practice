abstract class Asset{
  final String name;
  Asset({required this.name});

  double currentValue();
  void show(){
    print('$name: ₹${currentValue()}');
  }
}

class Stock extends Asset{
  double price;
  int qty;
  String? sector;

  Stock({required super.name ,required this.price, this.qty = 1, this.sector});

  Stock.fromMap(Map<String, dynamic> map)
      : price = map['price'],
        qty = map['qty'] ?? 1,
        sector = map['sector'],
        super(name: map['name']);

  @override
  double currentValue() =>  price*qty;

  @override
  void show() {
    super.show();
    if(sector == null){
      print('Sector: Not available');
    }else{
      print('Sector: $sector');
    }
  }
}

class MutualFund extends Asset {
  double nav;
  double units;

  MutualFund({required super.name, required this.nav, required this.units});

  @override
  double currentValue() => nav * units;
}

class Portfolio{
  final String owner;
  double _cash;
  List<Asset> _assets = [];

  Portfolio(this.owner, this._cash);

  double get cash => _cash;
  int get counter => _assets.length;
  List<Asset> get assets => List.unmodifiable(_assets);

  double get totalValue {
    double total = 0.0;
    for (var p in _assets) {
      total += p.currentValue();
    }
    return total;
  }

  double get netWorth => totalValue + cash;

  void show() {
    print('$owner: Net Worth: ₹$netWorth');
  }

  void deposit(double amount){
    if(amount <= 0){
      print('❌ Amount must be more than 0.');
    }else{
      _cash += amount;
      print('💰 Added ₹$amount. Cash: ₹$_cash');
    }
  }

  void buy(Asset asset) {
    double cost = asset.currentValue();
    if (cost > _cash) {
      print('❌ Not enough cash to buy ${asset.name}');
    }else{
      _cash -= cost;
      _assets.add(asset);
      print('✅ Bought ${asset.name} for ₹${asset.currentValue()}');
    }
  }

  void showAll(){
    if(_assets.isEmpty){
      print('No investments yet');
    }else{
      print('===== $owner\'s Portfolio =====');
      for(var p in _assets){
        p.show();
      }
      print('📦 Assets: $counter');
      print('💼 Invested: ₹$totalValue');
      print('💵 Cash: ₹$_cash');
      print('🏦 Net worth: ₹$netWorth');
      print('===============================');
    }
  }

}

void main(){
  Stock tcs = Stock(name: 'TCS', price: 3500, qty: 10, sector: 'IT');
  Stock idea = Stock(name: 'IDEA', price: 15, qty: 100);
  MutualFund fund = MutualFund(name: 'Nifty Index Fund', nav: 150, units: 200);

  tcs.show();
  idea.show();
  fund.show();

  Portfolio p = Portfolio('Ruchi', 100000);

  p.showAll();
  p.buy(tcs);
  p.buy(fund);
  p.buy(idea);
  p.buy(Stock(name: 'RELIANCE', price: 2900, qty: 20));
  p.deposit(-100);
  p.showAll();

  p.deposit(50000);

  List<Map<String, dynamic>> apiStocks = [
    {'name': 'INFY', 'price': 1500.0, 'qty': 4, 'sector': 'IT'},
    {'name': 'ITC', 'price': 420.0, 'qty': 10},
  ];

  List<Stock> stocks = apiStocks.map((m) => Stock.fromMap(m)).toList();

  for (var s in stocks) {
    p.buy(s);
  }

  p.showAll();
}

