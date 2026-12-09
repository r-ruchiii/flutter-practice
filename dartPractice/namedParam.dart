void stockInfo({required String name, required double price}){
  print('$name costs $price');
}

void main(){
  stockInfo(price : 4500, name : 'HDFCBANK');
}