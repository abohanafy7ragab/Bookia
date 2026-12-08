part of 'add_to_wishlist_cubit.dart';

@immutable
sealed class AddToWishlistState {}

final class AddToWishlistInitial extends AddToWishlistState {}
final class AddToWishlistSuccess extends AddToWishlistState {}
final class AddToWishlistError extends AddToWishlistState {}
final class AddToWishlistLaoding extends AddToWishlistState {}
