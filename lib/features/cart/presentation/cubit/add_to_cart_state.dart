part of 'add_to_cart_cubit.dart';

@immutable
sealed class AddToCartState {}

final class AddToCartInitial extends AddToCartState {}

final class AddToCartLaoding extends AddToCartState {}

final class AddToCartSuccess extends AddToCartState {}

final class AddToCartError extends AddToCartState {}

final class CartLaoding extends AddToCartState {}

final class CartSuccess extends AddToCartState {
  final CartData? cart;
  CartSuccess({required this.cart});
}

final class CartError extends AddToCartState {}

final class Cart2Laoding extends AddToCartState {}
