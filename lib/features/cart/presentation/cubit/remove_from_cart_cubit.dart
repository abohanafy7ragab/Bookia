import 'package:bloc/bloc.dart';
import 'package:bookia/features/cart/data/repo/cart_repo.dart';
import 'package:meta/meta.dart';

part 'remove_from_cart_state.dart';

class RemoveFromCartCubit extends Cubit<RemoveFromCartState> {
  RemoveFromCartCubit() : super(RemoveFromCartInitial());

  removeFromCart(int cartItemId) async {
    emit(RemoveFromCartLaoding());
    try {
      final response = await CartRepo.removeFromCart(cartItemId);
      if (response) {
        emit(RemoveFromCartSuccess());
      } else {
        emit(RemoveFromCartError());
      }
    } catch (e) {
        emit(RemoveFromCartError());
    }
  }
}
