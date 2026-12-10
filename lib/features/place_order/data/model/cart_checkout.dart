class CartChackout {
  Data? data;
  String? message;
  List<dynamic>? error;
  int? status;

  CartChackout({
    this.data,
    this.message,
    this.error,
    this.status,
  });

  factory CartChackout.fromJson(Map<String, dynamic> json) {
    return CartChackout(
      data: json['data'] != null ? Data.fromJson(json['data']) : null,
      message: json['message'],
      error: json['error'] != null ? List<dynamic>.from(json['error']) : null,
      status: json['status'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'data': data?.toJson(),
      'message': message,
      'error': error,
      'status': status,
    };
  }
}

class Data {
  int? id;
  User? user;
  String? total;
  List<CartItem>? cartItems;

  Data({
    this.id,
    this.user,
    this.total,
    this.cartItems,
  });

  factory Data.fromJson(Map<String, dynamic> json) {
    return Data(
      id: json['id'],
      user: json['user'] != null ? User.fromJson(json['user']) : null,
      total: json['total'],
      cartItems: json['cart_items'] != null
          ? (json['cart_items'] as List)
              .map((v) => CartItem.fromJson(v))
              .toList()
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'user': user?.toJson(),
      'total': total,
      'cart_items': cartItems?.map((v) => v.toJson()).toList(),
    };
  }
}

class User {
  int? userId;
  String? userName;
  String? address;
  String? phone;

  User({
    this.userId,
    this.userName,
    this.address,
    this.phone,
  });

  factory User.fromJson(Map<String, dynamic> json) {
    return User(
      userId: json['user_id'],
      userName: json['user_name'],
      address: json['address'],
      phone: json['phone'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'user_id': userId,
      'user_name': userName,
      'address': address,
      'phone': phone,
    };
  }
}

class CartItem {
  int? itemId;
  int? itemProductId;
  String? itemProductName;
  String? itemProductPrice;
  int? itemQuantity;
  String? itemTotal;

  CartItem({
    this.itemId,
    this.itemProductId,
    this.itemProductName,
    this.itemProductPrice,
    this.itemQuantity,
    this.itemTotal,
  });

  factory CartItem.fromJson(Map<String, dynamic> json) {
    return CartItem(
      itemId: json['item_id'],
      itemProductId: json['item_product_id'],
      itemProductName: json['item_product_name'],
      itemProductPrice: json['item_product_price'],
      itemQuantity: json['item_quantity'],
      itemTotal: json['item_total'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'item_id': itemId,
      'item_product_id': itemProductId,
      'item_product_name': itemProductName,
      'item_product_price': itemProductPrice,
      'item_quantity': itemQuantity,
      'item_total': itemTotal,
    };
  }
}