// Task 1: Your first class
//   Write a class Stock with:
//   - name (String) and price (double), with starting values '' and 0.0.
//
//   In main, make 2 stocks without a constructor (set the values with the dot), then print both names and prices.
//   TCS: 3500.0
//   INFY: 1500.0

// Task 2: Add a method
// Add a method showInfo() that prints TCS is trading at ₹3500.0. Call it on both stocks.

// Task 3: Add a constructor
// Change Stock to use a constructor with named parameters:
// Stock s1 = Stock(name: 'TCS', price: 3500.0);
// Remove the starting values (the constructor fills them in now). Make 3 stocks and call showInfo() on each.

// Task 4: A method that returns ⭐
// Add quantity (int) to the class and constructor. Then add a method:
// double totalValue()
// It returns price * quantity. In main, print:
// You hold 10 TCS worth ₹35000.0
// Remember the Day 6 and Day 7 lesson: the method should return the value, not print it. main does the printing. 😉
//
// Task 5: A list of objects ⭐⭐
// Make a List<Stock> called portfolio with your 3 stocks. Loop over it and call showInfo() on each.
// Bonus: work out the total value of the whole portfolio by adding up each stock's totalValue() (the same loop pattern as getAverage).


  class Stock{
    String name;
    double price;
    int quantity;

    Stock({required this.name ,required this.price,required this.quantity});

    void showInfo(){
      print('$name is trading at ₹$price');
    }

    double totalValue(){
      return price*quantity;
    }
  }

  void main(){
    // Stock stock1 = Stock();
    // stock1.name = 'TCS';
    // stock1.price = 3500.0;
    //
    // Stock stock2 = Stock();
    // stock2.name = 'INFY';
    // stock2.price = 1500.0;

    // print('${stock1.name} : ${stock1.price}');
    // stock1.showInfo();
    // print('${stock2.name} : ${stock2.price}');
    // stock2.showInfo();

    Stock s1 = Stock(name: "RELIANCE" , price : 800.0, quantity: 10);
    s1.showInfo();
    Stock s2 = Stock(name: "TCS", price: 3500.0,quantity:  12);
    s2.showInfo();
    Stock s3 = Stock(name: "INFY",price:  1500.0,quantity:  14);
    s3.showInfo();

    print('You hold ${s2.quantity} ${s2.name} worth ₹${s2.totalValue()}');

    List<Stock> portfolio = [s1,s2,s3];

    for (var entry in portfolio){
     entry.showInfo();
    }
  }