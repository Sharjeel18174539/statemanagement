import 'package:flutter/cupertino.dart';
class CartProvider with ChangeNotifier{
  int _quantity = 0;
  int get quantity => _quantity;

  void incrementQuantity(){
    _quantity++;
    notifyListeners();
  }
}

class AuthProvider with ChangeNotifier{
  String _name="Sharjeel";
  bool _isLoggedIn = false;
  String get name => _name;
  bool get loggedIn => _isLoggedIn;

  void changeName(String newName) {
    _name = newName;
    _isLoggedIn = true;
    notifyListeners();
  }

}