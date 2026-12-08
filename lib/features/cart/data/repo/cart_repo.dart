import 'package:bookia/core/networking/dio_factory.dart';
import 'package:bookia/features/cart/data/models/cart.dart';

class CartRepo {
  static Future<bool> addToCart(int productId) async {
    try {
      final response = await DioFactory.dio?.post(
        "/add-to-cart",
        data: {"product_id": productId},
      );
      if (response?.statusCode == 201) {
        return true;
      } else {
        return false;
      }
    } catch (e) {
      return false;
    }
  }

  static getCart() async {
    try {
      final response = await DioFactory.dio?.get("/cart");
      if (response?.statusCode == 200) {
        Cart cart = Cart.fromJson(response?.data);
        return cart.data;
      } else {
        return false;
      }
    } catch (e) {
      return false;
    }
  }

  static updateCart(int productId, int qoantity) async {
    try {
      final response = await DioFactory.dio?.post(
        "/update-cart",
        data: {"cart_item_id": productId, "quantity": qoantity},
      );
      if (response?.statusCode == 201) {
        return true;
      } else {
        return false;
      }
    } catch (e) {
      return false;
    }
  }

  static removeFromCart(int cartItemId) async {
    try {
      final response = await DioFactory.dio?.post(
        "/remove-from-cart",
        data: {"cart_item_id": cartItemId},
      );
      if (response?.statusCode == 200) {
        return true;
      } else {
        return false;
      }
    } catch (e) {
      return false;
    }
  }
}
