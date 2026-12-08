import 'package:bookia/core/routes/app_routes.dart';
import 'package:bookia/core/theme/app_colors.dart';
import 'package:bookia/core/theme/app_text_style.dart';
import 'package:bookia/features/wishlist/data/model/wishlist.dart';
import 'package:bookia/features/wishlist/presentation/cubit/cubit/remove_from_wishlist_cubit.dart';
import 'package:bookia/features/wishlist/presentation/cubit/wishlist_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class WishlistBookItem extends StatelessWidget {
  final WishlistItem product;
  const new({super.key, required this.product});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () {
        Navigator.pushNamed(
          context,
          AppRoutes.bookDetailsScreen,
          arguments: product.id,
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
                  product.image ?? "",
                  width: 141.w,
                  height: 176.h,
                  fit: BoxFit.cover,
                ),
              ),
              21.verticalSpace,
              Align(
                alignment: Alignment.centerLeft,
                child: Text(
                  product.name ?? "",
                  style: AppTextStyle.bookTitleItem,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
              8.23.verticalSpace,
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text("\$${product.price}", style: AppTextStyle.bookPriceItem),
                  GestureDetector(
                    onTap: () async {
                      await context
                          .read<RemoveFromWishlistCubit>()
                          .removeFromWishlist(product.id ?? 0);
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
                      child: Center(child: Icon(Icons.close, size: 16.r)),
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
