import 'package:flutter/material.dart';

import '../models/models.dart';

class ProductFormProvider extends ChangeNotifier {
  GlobalKey<FormState> formKey = new GlobalKey<FormState>();

  Product tempProduct;

  ProductFormProvider(this.tempProduct);

  bool isValidForm() {
    print(tempProduct.nom);
    print(tempProduct.price);
    print(tempProduct.avaliable);
    return formKey.currentState?.validate() ?? false;
  }

  updateAvaliability(bool value) {
    print(value);
    this.tempProduct.avaliable = value;
    notifyListeners();
  }
}
