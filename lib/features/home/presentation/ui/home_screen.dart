import 'package:bookia/core/routes/app_routes.dart';
import 'package:bookia/core/theme/app_colors.dart';
import 'package:bookia/core/theme/app_text_style.dart';
import 'package:bookia/features/home/data/models/Books_model.dart';
import 'package:bookia/features/home/presentation/cubit/cubit/slider_cubit.dart';
import 'package:bookia/features/home/presentation/cubit/home_cubit.dart';
import 'package:bookia/features/home/presentation/ui/widgets/book_item.dart';
import 'package:bookia/features/wishlist/presentation/cubit/cubit/add_to_wishlist_cubit.dart';
import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:skeletonizer/skeletonizer.dart';

class HomeScreen extends StatelessWidget {
  // final Products? product;
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: 12.w),
        child: CustomScrollView(
          slivers: [
            // 10.verticalSpace,
            SliverToBoxAdapter(
              child: BlocListener<AddToWishlistCubit,AddToWishlistState>(listener:(context, state) {
                if (state is AddToWishlistSuccess) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text('Added to wishlist'),
                        backgroundColor: Colors.green,
                        behavior: SnackBarBehavior.floating,
                        duration: Duration(seconds: 2),
                      ),
                    );
                  }else if(state is AddToWishlistError){
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text('Failed to add to wishlist'),
                        backgroundColor: Colors.green,
                        behavior: SnackBarBehavior.floating,
                        duration: Duration(seconds: 2),
                      ),
                    );
                  }
              },
              child: SizedBox.shrink(),
              ),
            ),
            SliverAppBar(
              pinned: true,
              elevation: 0,
              scrolledUnderElevation: 0,
              backgroundColor: AppColors.bgColor,
              title: Row(
                children: [
                  Image.asset(
                    "assets/images/book.png",
                    width: 24.w,
                    height: 24.h,
                    fit: BoxFit.contain,
                  ),
                  7.horizontalSpace,
                  Text(
                    "Bookia",
                    style: AppTextStyle.f20regular.copyWith(fontSize: 22.sp),
                  ),
                ],
              ),
              actions: [
                IconButton(
                  icon: const Icon(Icons.search),
                  onPressed: () =>
                      Navigator.pushNamed(context, AppRoutes.searchScreen),
                ),
              ],
            ),

            SliverToBoxAdapter(
              child: BlocBuilder<SliderCubit, SliderState>(
                builder: (context, state) {
                  if (state is SliderLaoding) {
                    // print("loading");
                    return Skeletonizer(
                      child: CarouselSlider(
                        options: CarouselOptions(height: 150.h),
                        items: [1, 2, 3, 4, 5].map((i) {
                          return Builder(
                            builder: (BuildContext context) {
                              return Container(
                                width: MediaQuery.of(context).size.width-46.w,
                                // margin: EdgeInsets.symmetric(horizontal: 5.0),
                                decoration: BoxDecoration(color: Colors.amber),
                                child: Text(
                                  'text $i',
                                  style: TextStyle(fontSize: 16.0),
                                ),
                              );
                            },
                          );
                        }).toList(),
                      ),
                    );
                  } else if (state is SliderSuccess) {
                    return CarouselSlider(
                      options: CarouselOptions(
                      height: 150.0.h,
                      autoPlay: true,
                      enlargeCenterPage: true,
                      ),
                      items: state.images?.map((i) {
                        return Builder(
                          builder: (BuildContext context) {
                            return Container(
                              // height: 150.h,
                              width: MediaQuery.of(context).size.width - 95.w,
                              // margin: EdgeInsets.symmetric(horizontal: 5.0),
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(10.r),
                              ),
                              child: Image.network("${i.image}"),
                            );
                          },
                        );
                      }).toList(),
                    );
                  } else if(state is SliderError){
                    return SizedBox(
                      height: 150.h,
                      child: Center(child: Text("error stste")),
                    );
                  }else{
                    return SizedBox(
                      height: 150.h,
                      child: Center(child: Text("error")),
                    );
              
                  }
                },
              ),
            ),
            // Text("data"),
            // 10.verticalSpace,
            SliverToBoxAdapter(
              child: Align(
                alignment: Alignment.centerLeft,
                child: Text("Best Seller",style: AppTextStyle.f20regular.copyWith(fontSize: 24.sp),)),
            ),
            BlocBuilder<HomeCubit, HomeState>(
              builder: (context, state) {
                if (state is GetBestSellerLaoding) {
                  return Skeletonizer.sliver(
                    child: SliverGrid.builder(
                      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: 2,
                        childAspectRatio: .55,
                        mainAxisSpacing: 14.h,
                        crossAxisSpacing: 18.h,
                      ),
                      itemBuilder: (context, index) {
                        return BookItem(
                          product: Products(
                            image: "https://www.magnific.com/free-photos-vectors/book",
                            name: "test",
                            price: "99",
                          ),
                          productId: 0,
                        );
                      },
                      itemCount: 6,
                    ),
                  );
                } else if (state is GetBestSellersuccess) {
                  return SliverGrid.builder(
                    gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 2,
                      childAspectRatio: .55,
                      mainAxisSpacing: 14.h,
                      crossAxisSpacing: 18.h,
                    ),
                    itemBuilder: (context, index) {
                      return BookItem(product: state.products?[index],productId: state.products?[index].id??0);
                    },
                    itemCount: state.products?.length,
                  );
                } else if (state is GetBestSellerError) {
                  return SliverToBoxAdapter(child: Center(child: Text(state.error ?? "")));
                }
                return SliverToBoxAdapter(child: Center(child: Text("error")));
              },
            ),
          ],
        ),
      ),
    );
  }
}
