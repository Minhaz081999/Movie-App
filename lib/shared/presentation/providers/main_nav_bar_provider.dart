import 'package:flutter/cupertino.dart';

class MainNavBarProvider extends ChangeNotifier{

  int _selectedIndex = 0;
  int get selectedIndex => _selectedIndex;

  Future<void> setIndex( int currentIndex ) async{

    _selectedIndex = currentIndex;
    notifyListeners();
  }

  void backToHome(){
    setIndex(0);
    notifyListeners();
  }

}