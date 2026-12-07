import 'package:bloc/bloc.dart';
import 'package:bookia/features/wishlist/data/model/wishlist.dart';
import 'package:bookia/features/wishlist/data/repo/wishlist_repo.dart';
import 'package:meta/meta.dart';

part 'wishlist_state.dart';

class WishlistCubit extends Cubit<WishlistState> {
  WishlistCubit() : super(WishlistInitial());

  Future<void> wishlist() async {
    emit(WishlistLaoding());
    try {
      final response = await WishlistRepo.getWishlist();
      if (response is Wishlist) {
        emit(WishlistSuccess(wishList: response));
      } else {
        emit(WishlistError());
      }
    } catch (e) {
      emit(WishlistError());
    }
  }
}
