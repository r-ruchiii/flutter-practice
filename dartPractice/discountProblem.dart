
// 1. An arrow function discount(double price, double percent) that returns price * percent / 100.
// 2. A function showFinalPrice with named parameters item (required) and price (required). Inside it:
// - Call discount(price, 10) and catch the result in a variable.
// - Work out finalPrice = price - discountAmount.
// - Print: Shirt: ₹1000.0 → ₹900.0 after discount
//
// Call it from main with showFinalPrice(item: 'Shirt', price: 1000);

double discount(double price, double percent) => price*percent/100;

void showFinalPrice({required String item, required double price}){
  double discountAmount = discount(price, 10);
  double finalPrice = price - discountAmount;
  print('$item: $price -> $finalPrice After discount');
}

void main(){
  showFinalPrice(item: 'Shirt', price: 1000);
}