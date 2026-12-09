void welcome(String name, [String city = 'India']){
  print('Welcome $name from $city');
}

void main(){
  welcome('Ruchi');
  welcome('Ruchi', 'Panipat');
}