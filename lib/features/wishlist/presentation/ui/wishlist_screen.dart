import 'package:bookia/core/theme/app_text_style.dart';
import 'package:bookia/features/wishlist/data/model/wishlist.dart';
import 'package:bookia/features/wishlist/presentation/cubit/cubit/remove_from_wishlist_cubit.dart';
import 'package:bookia/features/wishlist/presentation/cubit/wishlist_cubit.dart';
import 'package:bookia/features/wishlist/presentation/ui/widget/wishlist_book_item.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:skeletonizer/skeletonizer.dart';

class WishlistScreen extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: 22.0.w),
        child: Column(
          children: [
            11.verticalSpace,
            Text(
              "Wishlist",
              style: AppTextStyle.f20regular.copyWith(fontSize: 24.sp),
            ),
            31.verticalSpace,
            Expanded(
              child: BlocBuilder<WishlistCubit, WishlistState>(
                builder: (context, state) {
                  if (state is WishlistLaoding) {
                    return Skeletonizer(
                      child: GridView.builder(
                        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: 2,
                          childAspectRatio: .55,
                          mainAxisSpacing: 14.h,
                          crossAxisSpacing: 18.h,
                        ),
                        itemBuilder: (context, index) {
                          return WishlistBookItem(
                            product: WishlistItem(
                              id: 15,
                              name: "name",
                              price: "12",
                              image: "https://images.search.yahoo.com/search/images;_ylt=A2RSHTrghRVr7AIAQXWJzbkF;_ylu=Y29sbwNldS13ZXN0LTEEcG9zAzEEdnRpZAMEc2VjA3Ny?fr=mcafee&p=image&imgurl=https%3A%2F%2Fimages.pexels.com%2Fphotos%2F31284696%2Fpexels-photo-31284696.jpeg%3Fcs%3Dsrgb%26dl%3Dpexels-optical-chemist-340351297-31284696.jpg%26fm%3Djpg",
                            ),
                          );
                        },
                        itemCount: 6,
                      ),
                    );
                  } else if (state is WishlistSuccess) {
                    final items = state.wishList.data?.data ?? [];
                    return GridView.builder(
                      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: 2,
                        childAspectRatio: .55,
                        mainAxisSpacing: 14.h,
                        crossAxisSpacing: 18.h,
                      ),
                      itemBuilder: (context, index) {
                        return WishlistBookItem(product: items[index]);
                      },
                      itemCount: state.wishList.data?.data?.length??0,
                    );
                  } else if (state is WishlistError) {
                    return Center(child: Text("error state"));
                  }
                    return Center(child: Text("error"));
                },
              ),
            ),
            BlocListener<RemoveFromWishlistCubit,RemoveFromWishlistState>(listener:(context, state) {
                if (state is RemoveFromWishlistSuccess) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text('Removed from wishlist'),
                        backgroundColor: Colors.green,
                        behavior: SnackBarBehavior.floating,
                        duration: Duration(seconds: 2),
                      ),
                    );
                  }else if(state is RemoveFromWishlistError){
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text('Failed to remove from wishlist'),
                        backgroundColor: Colors.green,
                        behavior: SnackBarBehavior.floating,
                        duration: Duration(seconds: 2),
                      ),
                    );
                  }
              },
              child: SizedBox.shrink(),
              ),
          ],
        ),
      ),
    );
  }
}
