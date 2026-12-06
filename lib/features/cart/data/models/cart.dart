class Cart {
  final CartData? data;
  final String? message;
  final List<dynamic>? error;
  final int? status;

  Cart({this.data, this.message, this.error, this.status});

  factory Cart.fromJson(Map<String, dynamic> json) => Cart(
        data: json['data'] == null ? null : CartData.fromJson(json['data']),
        message: json['message'] as String?,
        error: json['error'] as List<dynamic>?,
        status: json['status'] as int?,
      );

  Map<String, dynamic> toJson() => {
        'data': data?.toJson(),
        'message': message,
        'error': error,
        'status': status,
      };
}

class CartData {
  final int? id;
  final CartUser? user;
  final String? total;
  final List<CartItem>? cartItems;

  CartData({this.id, this.user, this.total, this.cartItems});

  factory CartData.fromJson(Map<String, dynamic> json) => CartData(
        id: json['id'] as int?,
        user: json['user'] == null ? null : CartUser.fromJson(json['user']),
        total: json['total']?.toString(),
        cartItems: (json['cart_items'] as List<dynamic>?)
            ?.map((e) => CartItem.fromJson(e as Map<String, dynamic>))
            .toList(),
      );

  Map<String, dynamic> toJson() => {
        'id': id,
        'user': user?.toJson(),
        'total': total,
        'cart_items': cartItems?.map((e) => e.toJson()).toList(),
      };
}

class CartUser {
  final int? userId;
  final String? userName;

  CartUser({this.userId, this.userName});

  factory CartUser.fromJson(Map<String, dynamic> json) => CartUser(
        userId: json['user_id'] as int?,
        userName: json['user_name'] as String?,
      );

  Map<String, dynamic> toJson() => {
        'user_id': userId,
        'user_name': userName,
      };
}

class CartItem {
  final int? itemId;
  final int? itemProductId;
  final String? itemProductName;
  final String? itemProductImage;
  final String? itemProductPrice;
  final int? itemProductDiscount;
  final double? itemProductPriceAfterDiscount;
  final int? itemProductStock;
  final int? itemQuantity;
  final double? itemTotal;

  CartItem({
    this.itemId,
    this.itemProductId,
    this.itemProductName,
    this.itemProductImage,
    this.itemProductPrice,
    this.itemProductDiscount,
    this.itemProductPriceAfterDiscount,
    this.itemProductStock,
    this.itemQuantity,
    this.itemTotal,
  });

  factory CartItem.fromJson(Map<String, dynamic> json) => CartItem(
        itemId: json['item_id'] as int?,
        itemProductId: json['item_product_id'] as int?,
        itemProductName: json['item_product_name'] as String?,
        itemProductImage: json['item_product_image'] as String?,
        itemProductPrice: json['item_product_price']?.toString(),
        itemProductDiscount: json['item_product_discount'] as int?,
        itemProductPriceAfterDiscount:
            (json['item_product_price_after_discount'] as num?)?.toDouble(),
        itemProductStock: json['item_product_stock'] as int?,
        itemQuantity: json['item_quantity'] as int?,
        itemTotal: (json['item_total'] as num?)?.toDouble(),
      );

  Map<String, dynamic> toJson() => {
        'item_id': itemId,
        'item_product_id': itemProductId,
        'item_product_name': itemProductName,
        'item_product_image': itemProductImage,
        'item_product_price': itemProductPrice,
        'item_product_discount': itemProductDiscount,
        'item_product_price_after_discount': itemProductPriceAfterDiscount,
        'item_product_stock': itemProductStock,
        'item_quantity': itemQuantity,
        'item_total': itemTotal,
      };
}