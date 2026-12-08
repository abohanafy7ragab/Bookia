part of 'remove_from_wishlist_cubit.dart';

@immutable
sealed class RemoveFromWishlistState {}

final class RemoveFromWishlistInitial extends RemoveFromWishlistState {}
final class RemoveFromWishlistSuccess extends RemoveFromWishlistState {}
final class RemoveFromWishlistLaoding extends RemoveFromWishlistState {}
final class RemoveFromWishlistError extends RemoveFromWishlistState {}
