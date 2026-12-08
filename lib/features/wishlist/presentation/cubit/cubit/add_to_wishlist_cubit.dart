import 'package:bloc/bloc.dart';
import 'package:bookia/features/wishlist/data/repo/wishlist_repo.dart';
import 'package:meta/meta.dart';

part 'add_to_wishlist_state.dart';

class AddToWishlistCubit extends Cubit<AddToWishlistState> {
  AddToWishlistCubit() : super(AddToWishlistInitial());

  addToWishlist(int productId) async {
    emit(AddToWishlistLaoding());
    try {
      final response = await WishlistRepo.addToWishlist(productId);
      if (response) {
        emit(AddToWishlistSuccess());
      } else {
        emit(AddToWishlistError());
      }
    } catch (e) {
      emit(AddToWishlistError());
    }
  }
}
