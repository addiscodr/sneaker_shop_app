import 'package:flutter/material.dart';
import 'package:sneaker_shop_app/models/shoe.dart';

class Cart extends ChangeNotifier {
  // list of shoes for sale
  List<Shoe> shoeShop = [
    Shoe(
      name: "Zoom FREAK",
      price: "236",
      imagePath: "assets/images/nike01.jpg",
      description: "The forward-looking design of his latest signature shoe.",
    ),
    Shoe(
      name: "KD Treys",
      price: "240",
      imagePath: "assets/images/nike02.jpg",
      description:
          "A secure midfoot strap is suited for scoring binges and defensive.",
    ),
    Shoe(
      name: "Air Jordan",
      price: "230",
      imagePath: "assets/images/nike03.jpg",
      description:
          "You've got the hops and the speed-lace up in shoes that enhance",
    ),
    Shoe(
      name: "Kyrie 6",
      price: "195",
      imagePath: "assets/images/nike04.jpg",
      description:
          "Bouncy cushioning is paired with soft yet supportive foam for res....",
    ),
  ];

  // list of items in user cart
  List<Shoe> userCart = [];

  // get list of shoes for sale
  List<Shoe> getShoeList() {
    return shoeShop;
  }

  // get cart
  List<Shoe> getUserCart() {
    return userCart;
  }

  // add items to cart
  void addItemToCart(Shoe shoe) {
    userCart.add(shoe);
    notifyListeners();
  }

  // remove item from cart
  void removeItemFromCart(Shoe shoe) {
    userCart.remove(shoe);
    notifyListeners();
  }
}
