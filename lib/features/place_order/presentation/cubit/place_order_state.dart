part of 'place_order_cubit.dart';

@immutable
sealed class PlaceOrderState {}

final class PlaceOrderInitial extends PlaceOrderState {}

final class GetOrderSuccess extends PlaceOrderState {
  final CartChackout? total;
  GetOrderSuccess({required this.total});
}

final class GetOrderError extends PlaceOrderState {}

final class GetOrderLaoding extends PlaceOrderState {}
