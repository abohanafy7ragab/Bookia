import 'package:bloc/bloc.dart';
import 'package:bookia/features/place_order/data/model/cart_checkout.dart';
import 'package:bookia/features/place_order/data/repo/place_order_repo.dart';
import 'package:meta/meta.dart';

part 'place_order_state.dart';

class PlaceOrderCubit extends Cubit<PlaceOrderState> {
  PlaceOrderCubit() : super(PlaceOrderInitial());

  getOrder() async {
    emit(GetOrderLaoding());
    try {
      final response = await PlaceOrderRepo.checkout();
      if (response is CartChackout) {
        emit(GetOrderSuccess(total: response));
      } else {
        emit(GetOrderError());
      }
    } catch (e) {
      emit(GetOrderError());
    }
  }
}
