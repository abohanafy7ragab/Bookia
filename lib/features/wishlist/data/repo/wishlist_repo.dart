import 'package:bookia/core/networking/dio_factory.dart';
import 'package:bookia/features/wishlist/data/model/wishlist.dart';

class WishlistRepo {
  static getWishlist() async {
    try {
      final response = await DioFactory.dio?.get("/wishlist");
      if (response?.statusCode == 200) {
        final Wishlist wishList = Wishlist.fromJson(response?.data);
        return wishList;
      } else {
        return false;
      }
    } catch (e) {
      return false;
    }
  }

  static addToWishlist(int productId) async {
    try {
      final response = await DioFactory.dio?.post(
        "/add-to-wishlist",
        data: {"product_id": productId},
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
  
  static removeFormWishlist(int productId) async {
    try {
      final response = await DioFactory.dio?.post(
        "/remove-from-wishlist",
        data: {"product_id": productId},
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
