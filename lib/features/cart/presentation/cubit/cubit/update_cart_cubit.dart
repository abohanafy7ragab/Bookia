import 'package:bloc/bloc.dart';
import 'package:bookia/features/cart/data/repo/cart_repo.dart';
import 'package:meta/meta.dart';

part 'update_cart_state.dart';

class UpdateCartCubit extends Cubit<UpdateCartState> {
  UpdateCartCubit() : super(UpdateCartInitial());

  Future<void> updateCart(int productId, int qoantity) async {
    emit(UpdateCartLaoding());
    try {
      final response = await CartRepo.updateCart(productId, qoantity);
      if (response) {
        emit(UpdateCartSuccess());
      } else {
        emit(UpdateCartError());
      }
    } catch (e) {
      emit(UpdateCartError());
    }
  }  
}
