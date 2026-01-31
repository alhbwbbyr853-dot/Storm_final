import 'package:flutter/material.dart';
import 'package:get/get.dart';

class Thmecontroller extends GetxController{
  var isDarkMod=true.obs;

  void togglTheme(bool value){
    isDarkMod.value=value;

    if(value){
      Get.changeThemeMode(ThemeMode.dark);
    }
    else{
      Get.changeThemeMode(ThemeMode.light);
    }
  }
}