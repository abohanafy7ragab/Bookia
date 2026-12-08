part of 'remove_from_cart_cubit.dart';

@immutable
sealed class RemoveFromCartState {}

final class RemoveFromCartInitial extends RemoveFromCartState {}
final class RemoveFromCartSuccess extends RemoveFromCartState {}
final class RemoveFromCartLaoding extends RemoveFromCartState {}
final class RemoveFromCartError extends RemoveFromCartState {}
