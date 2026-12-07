part of 'wishlist_cubit.dart';

@immutable
sealed class WishlistState {}

final class WishlistInitial extends WishlistState {}

final class WishlistSuccess extends WishlistState {
  final Wishlist wishList;
  WishlistSuccess({required this.wishList});
}

final class WishlistError extends WishlistState {}

final class WishlistLaoding extends WishlistState {}
