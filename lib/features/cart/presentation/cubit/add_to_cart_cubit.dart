import 'package:bloc/bloc.dart';
import 'package:bookia/features/cart/data/models/cart.dart';
import 'package:bookia/features/cart/data/repo/cart_repo.dart';
import 'package:meta/meta.dart';

part 'add_to_cart_state.dart';

class AddToCartCubit extends Cubit<AddToCartState> {
  AddToCartCubit() : super(AddToCartInitial());

  addToCart(int productId) async {
    emit(AddToCartLaoding());
    final response = await CartRepo.addToCart(productId);
    if (response) {
      emit(AddToCartSuccess());
    } else {
      emit(AddToCartError());
    }
  }

  Future<void> cart() async {
    emit(CartLaoding());
    try {
      final response = await CartRepo.getCart();
      if (response is CartData) {
        emit(CartSuccess(cart: response));
      } else {
        emit(CartError());
      }
    } catch (e) {
      emit(CartError());
    }
  }
}
