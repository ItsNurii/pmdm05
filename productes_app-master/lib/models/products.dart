import 'dart:convert';

class Product {
  bool avaliable;
  String nom;
  String? picture;
  double price;
  String? id;

  Product(
      {required this.avaliable,
      required this.nom,
      this.picture,
      required this.price,
      this.id});

  factory Product.fromJson(String str) => Product.fromMap(json.decode(str));

  String toJson() => json.encode(toMap());

  factory Product.fromMap(Map<String, dynamic> json) => Product(
        avaliable: json["avaliable"],
        nom: json["nom"],
        picture: json["picture"],
        price: json["price"].toDouble(),
      );

  Map<String, dynamic> toMap() => {
        "avaliable": avaliable,
        "nom": nom,
        "picture": picture,
        "price": price,
      };

  Product copy() => Product(
        avaliable: this.avaliable,
        nom: this.nom,
        picture: this.picture,
        price: this.price,
        id: this.id,
      );
}
