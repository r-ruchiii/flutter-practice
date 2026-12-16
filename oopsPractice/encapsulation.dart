class Holdings{
  final String name;
  int _qty;

  Holdings(this.name,this._qty);
  int get qty => _qty;

  void buy(int count){
    if(count<= 0){
      print('❌ Count must be more than 0');
    }else{
      _qty += count;
      print('✅ Bought $count $name. Now you hold $qty');
    }
  }

  void sell(int count){
    if(count<= 0){
      print('❌ Count must be more than 0');
    }else if(count > qty){
      print('❌ You only have $qty $name');
    }else{
      _qty -= count;
      print('✅ Sold $count $name. Now you hold $qty');
    }
  }
}

void main(){
  Holdings h = Holdings('TCS', 10);
  h.buy(5);
  h.buy(0);
  h.sell(3);
  h.sell(100);
  h.sell(-2);
}