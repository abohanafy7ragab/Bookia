import 'package:bookia/core/routes/app_routes.dart';
import 'package:bookia/core/theme/app_colors.dart';
import 'package:bookia/core/theme/app_text_style.dart';
import 'package:bookia/features/home/data/models/Books_model.dart';
import 'package:bookia/features/wishlist/presentation/cubit/cubit/add_to_wishlist_cubit.dart';
import 'package:bookia/features/wishlist/presentation/cubit/wishlist_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class BookItem extends StatelessWidget {
  final Products? product;
  final int productId;
  const new({super.key, required this.product, required this.productId});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () {
        Navigator.pushNamed(
          context,
          AppRoutes.bookDetailsScreen,
          arguments: product?.id,
        );
      },
      child: Container(
        width: 163.w,
        height: 281.h,
        color: AppColors.containerLightTheme,
        child: Padding(
          padding: EdgeInsets.only(
            top: 12.h,
            right: 11.w,
            left: 11.w,
            bottom: 12.h,
          ),
          child: Column(
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(10.r),
                child: Image.network(
                  product?.image ?? "",
                  width: 141.w,
                  height: 176.h,
                  fit: BoxFit.cover,
                ),
              ),
              21.verticalSpace,
              Align(
                alignment: Alignment.centerLeft,
                child: Text(
                  product?.name ?? "",
                  style: AppTextStyle.bookTitleItem,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
              8.23.verticalSpace,
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    "\$${product?.price ?? ""}",
                    style: AppTextStyle.bookPriceItem,
                  ),
                  GestureDetector(
                    onTap: () async {
                      // context.read<AddToCartCubit>().addToCart(productId);
                      await context.read<AddToWishlistCubit>().addToWishlist(
                        productId,
                      );
                      context.read<WishlistCubit>().wishlist();
                    },
                    child: Container(
                      // padding: EdgeInsets.all(0.r),
                      width: 22.w,
                      height: 22.h,
                      decoration: BoxDecoration(
                        // color: AppColors.dark,
                        border: BoxBorder.all(width: 2),
                        borderRadius: BorderRadius.circular(11.r),
                      ),
                      child: Center(child: Icon(Icons.add, size: 16.r)),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
