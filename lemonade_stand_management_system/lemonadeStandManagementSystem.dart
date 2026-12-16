import 'dart:io';

void avlDenomination(Map<int, int> denominationCount){
  for(var entry in denominationCount.entries){
    stdout.write('${entry.key} : ');
    int? number = int.parse(stdin.readLineSync()!);
    denominationCount[entry.key] = number;
  }
  print('Available Denomination : $denominationCount');
}

void totalBalance(Map<int, int> denominationCount){
  int sum =0;
  for(var entry in denominationCount.entries){
    sum += entry.key * entry.value;
  }
  print('Opening Balance: $sum');
}

void main() {
  print('-------------Welcome to Univest Lemonade Stand---------------');
  print('[Shopkeeper]: Please enter your available denomination(100/50/20/10/5/2/1) below ->  ');
  Map<int, int> denominationCount = {100 : 0, 50  : 0, 20  : 0, 10  : 0, 5   : 0, 2   : 0, 1   : 0};

  //avlDenomination(denominationCount);
 // totalBalance(denominationCount);

  Map<String, int> menu = {'Classic Lemonade' : 30, 'Strawberry Lemonade' : 50, 'Mint Lemonade' : 40, 'Orange Juice' : 60, 'Lemon Iced Tea' : 45, 'Cookies' : 25};

  print('Hey! Please select items from Menu below.');
  print('=== MENU ===');
  print('0. Finish Order');
  List<String> menuItems = menu.keys.toList();
  for (int i = 0; i < menuItems.length; i++) {
    print('${i + 1}. ${menuItems[i]} - ₹${menu[menuItems[i]]}');
  }
  print('============\n');

  List<String> customerCart = [];
  int totalBill =0;

  print('---Enter the item code(1-${menu.length} & 0 to Finish order)---');

  while(true) {
    stdout.write('Enter Item : ');
    int? itemNumber = int.parse(stdin.readLineSync()!);
    if(itemNumber == 0){
      break;
    }
    customerCart.add(menuItems[itemNumber - 1]);
    print(customerCart);
    for(var entry in customerCart){
      totalBill += menu[entry] ?? 0;
    }
  }
    print('Bill : $totalBill');
}