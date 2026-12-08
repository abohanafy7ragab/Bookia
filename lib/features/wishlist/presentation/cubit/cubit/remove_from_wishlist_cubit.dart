import 'package:bloc/bloc.dart';
import 'package:bookia/features/wishlist/data/repo/wishlist_repo.dart';
import 'package:meta/meta.dart';

part 'remove_from_wishlist_state.dart';

class RemoveFromWishlistCubit extends Cubit<RemoveFromWishlistState> {
  RemoveFromWishlistCubit() : super(RemoveFromWishlistInitial());

  removeFromWishlist(int productId) async {
    emit(RemoveFromWishlistLaoding());
    try {
      final response = await WishlistRepo.removeFormWishlist(productId);
      if (response) {
        emit(RemoveFromWishlistSuccess());
      } else {
        emit(RemoveFromWishlistError());
      }
    } catch (e) {
        emit(RemoveFromWishlistError());
    }
  }
}
