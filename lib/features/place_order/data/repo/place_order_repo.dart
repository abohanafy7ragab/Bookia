import 'package:bookia/core/networking/dio_factory.dart';
import 'package:bookia/features/place_order/data/model/cart_checkout.dart';

class PlaceOrderRepo {
  static checkout() async {
    try {
      final response = await DioFactory.dio?.get("/checkout");
      if (response?.statusCode == 200) {
        final CartChackout cart = CartChackout.fromJson(response?.data);
        return cart;
      } else {
        return false;
      }
    } catch (e) {
      return false;
    }
  }
}
