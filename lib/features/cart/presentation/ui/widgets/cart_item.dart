import 'package:bookia/core/routes/app_routes.dart';
import 'package:bookia/core/theme/app_colors.dart';
import 'package:bookia/core/theme/app_text_style.dart';
import 'package:bookia/features/cart/data/models/cart.dart';
import 'package:bookia/features/cart/presentation/cubit/add_to_cart_cubit.dart';
import 'package:bookia/features/cart/presentation/cubit/cubit/update_cart_cubit.dart';
import 'package:bookia/features/cart/presentation/cubit/remove_from_cart_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class CartItem2 extends StatelessWidget {
  final CartItem cartItem;
  const new({super.key, required this.cartItem});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.only(
        top: 6.h,
        bottom: 6.h,
        left: 10.w,
        // right: 10.w
      ),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(10.r),
        color: AppColors.containerLightTheme,
        border: Border.all(color: AppColors.border),
      ),
      child: Row(
        children: [
          GestureDetector(
            onTap: () {
              Navigator.pushNamed(
                context,
                AppRoutes.bookDetailsScreen,
                arguments: cartItem.itemProductId,
              );
            },
            child: Image.network(
              "${cartItem.itemProductImage}",
              height: 105.h,
              width: 94.w,
              fit: BoxFit.cover,
            ),
          ),
          20.horizontalSpace,
          SizedBox(
            height: 105.h,
            width: 225.w,
            child: Column(
              mainAxisSize: MainAxisSize.max,
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Expanded(
                      child: Text(
                        "${cartItem.itemProductName}",
                        style: AppTextStyle.f20regular.copyWith(
                          fontSize: 18.sp,
                        ),
                        overflow: TextOverflow.ellipsis,
                        maxLines: 1,
                      ),
                    ),
                    GestureDetector(
                      onTap: () async {
                        await context.read<RemoveFromCartCubit>().removeFromCart(
                          cartItem.itemId ?? 0,
                        );
                        context.read<AddToCartCubit>().cart();
                      },
                      child: Container(
                        padding: EdgeInsets.all(.1.r),
                        decoration: BoxDecoration(
                          border: Border.all(width: 2),
                          borderRadius: BorderRadius.circular(13.r),
                        ),
                        child: Center(child: Icon(Icons.close)),
                      ),
                    ),
                  ],
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    Text(
                      "\$${cartItem.itemProductPriceAfterDiscount}",
                      style: AppTextStyle.f15dark,
                    ),
                  ],
                ),
                Row(
                  children: [
                    SizedBox(
                      height: 30.h,
                      width: 113.w,
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          GestureDetector(
                            onTap: () async {
                              await context.read<UpdateCartCubit>().updateCart(
                                cartItem.itemId ?? 0,
                                (cartItem.itemQuantity ?? 4) + 1,
                              );
                              context.read<AddToCartCubit>().cart();
                            },
                            child: Container(
                              width: 30,
                              height: 30,
                              decoration: BoxDecoration(
                                color: AppColors.border,
                              ),
                              child: Center(child: Icon(Icons.add)),
                            ),
                          ),
                          Text(
                            "${cartItem.itemQuantity}",
                            style: AppTextStyle.f18Black600,
                          ),
                          GestureDetector(
                            onTap: () async {
                              await context.read<UpdateCartCubit>().updateCart(
                                cartItem.itemId ?? 0,
                                (cartItem.itemQuantity ?? 4) - 1,
                              );
                              context.read<AddToCartCubit>().cart();
                            },
                            child: Container(
                              width: 30,
                              height: 30,
                              decoration: BoxDecoration(
                                color: AppColors.border,
                              ),
                              child: Center(child: Icon(Icons.remove)),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
