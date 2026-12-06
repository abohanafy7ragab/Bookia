part of 'update_cart_cubit.dart';

@immutable
sealed class UpdateCartState {}

final class UpdateCartInitial extends UpdateCartState {}


final class UpdateCartLaoding extends UpdateCartState {}

final class UpdateCartSuccess extends UpdateCartState {}

final class UpdateCartError extends UpdateCartState {}
