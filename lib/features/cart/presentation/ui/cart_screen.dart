import 'package:bookia/core/routes/app_routes.dart';
import 'package:bookia/core/theme/app_colors.dart';
import 'package:bookia/core/theme/app_text_style.dart';
import 'package:bookia/core/widgets/app_button.dart';
import 'package:bookia/features/cart/data/models/cart.dart';
import 'package:bookia/features/cart/presentation/cubit/add_to_cart_cubit.dart';
import 'package:bookia/features/cart/presentation/cubit/cubit/update_cart_cubit.dart';
import 'package:bookia/features/cart/presentation/cubit/remove_from_cart_cubit.dart';
import 'package:bookia/features/cart/presentation/ui/widgets/cart_item.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:loading_animation_widget/loading_animation_widget.dart';

class CartScreen extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 11.w),
          child: Stack(
            fit: StackFit.expand,
            children: [
              Column(
                children: [
                  BlocListener<UpdateCartCubit, UpdateCartState>(
                    listener: (context, state) {
                      if (state is UpdateCartSuccess) {
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(
                            content: Text('updated to cart'),
                            backgroundColor: Colors.green,
                            behavior: SnackBarBehavior.floating,
                            duration: Duration(seconds: 2),
                          ),
                        );
                      } else if (state is UpdateCartError) {
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(
                            content: Text('Failed to Update cart item'),
                            backgroundColor: Colors.green,
                            behavior: SnackBarBehavior.floating,
                            duration: Duration(seconds: 2),
                          ),
                        );
                      }
                    },
                    child: SizedBox.shrink(),
                  ),
                  BlocListener<RemoveFromCartCubit, RemoveFromCartState>(
                    listener: (context, state) {
                      if (state is RemoveFromCartSuccess) {
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(
                            content: Text('removed from cart'),
                            backgroundColor: Colors.green,
                            behavior: SnackBarBehavior.floating,
                            duration: Duration(seconds: 2),
                          ),
                        );
                      } else if (state is RemoveFromCartError) {
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(
                            content: Text('Failed to remove from cart'),
                            backgroundColor: Colors.green,
                            behavior: SnackBarBehavior.floating,
                            duration: Duration(seconds: 2),
                          ),
                        );
                      }
                    },
                    child: SizedBox.shrink(),
                  ),
                  11.verticalSpace,
                  Align(
                    alignment: Alignment.center,
                    child: Text(
                      "My cart",
                      style: AppTextStyle.f20regular.copyWith(fontSize: 24.sp),
                    ),
                  ),
                  26.verticalSpace,
                  BlocBuilder<AddToCartCubit, AddToCartState>(
                    builder: (context, state) {
                      if (state is CartLaoding) {
                        return Center(
                          child: LoadingAnimationWidget.inkDrop(
                            color: AppColors.main,
                            size: 30,
                          ),
                        );
                      } else if (state is CartSuccess) {
                        return Expanded(
                          child: ListView.separated(
                            // padding: const EdgeInsets.all(16),
                            itemCount: state.cart?.cartItems?.length ?? 0,
                            itemBuilder: (context, index) {
                              return CartItem2(
                                cartItem:
                                    state.cart?.cartItems?[index] ?? CartItem(),
                              );
                            },
                            separatorBuilder: (context, index) =>
                                const Divider(),
                          ),
                        );
                      } else if (state is CartError) {
                        return SizedBox(
                          height: 110.h,
                          child: Center(child: Text("Error state")),
                        );
                      } else {
                        return SizedBox(
                          height: 110.h,
                          child: Center(child: Text("Error")),
                        );
                      }
                    },
                  ),
                ],
              ),
              Positioned(
                bottom: 4,
                left: 0,
                right: 0,
                child: AppButton(
                  text: "Checkout",
                  onTap: () {
                    Navigator.pushNamed(context, AppRoutes.placeOrderScreen);
                  },
                ),
              ),
              Positioned(
                right: 0,
                left: 0,
                bottom: 85.h,
                child: BlocBuilder<AddToCartCubit, AddToCartState>(
                  builder: (context, state) {
                    if (state is CartLaoding) {
                      return Container(
                        margin: EdgeInsets.symmetric(horizontal: 15.w),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text("Total", style: AppTextStyle.f20gray700),
                            Text(
                              "\$",
                              style: AppTextStyle.f20regular.copyWith(
                                fontWeight: FontWeight(700),
                              ),
                            ),
                          ],
                        ),
                      );
                    } else if (state is CartSuccess) {
                      return Container(
                        margin: EdgeInsets.symmetric(horizontal: 15.w),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text("Total", style: AppTextStyle.f20gray700),
                            Text(
                              "\$ ${state.cart?.total}",
                              style: AppTextStyle.f20regular.copyWith(
                                fontWeight: FontWeight(700),
                              ),
                            ),
                          ],
                        ),
                      );
                    } else if (state is CartError) {
                      return Container(
                        margin: EdgeInsets.symmetric(horizontal: 15.w),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text("Total", style: AppTextStyle.f20gray700),
                            Text(
                              "0.00",
                              style: AppTextStyle.f20regular.copyWith(
                                fontWeight: FontWeight(700),
                              ),
                            ),
                          ],
                        ),
                      );
                    } else {
                      return Container(
                        margin: EdgeInsets.symmetric(horizontal: 15.w),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text("Total", style: AppTextStyle.f20gray700),
                            Text(
                              "0",
                              style: AppTextStyle.f20regular.copyWith(
                                fontWeight: FontWeight(700),
                              ),
                            ),
                          ],
                        ),
                      );
                    }
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
