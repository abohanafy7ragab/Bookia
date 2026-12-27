import 'package:bookia/core/theme/app_colors.dart';
import 'package:bookia/core/theme/app_text_style.dart';
import 'package:bookia/core/widgets/app_button.dart';
import 'package:bookia/core/widgets/arrow_back.dart';
import 'package:bookia/features/place_order/presentation/cubit/place_order_cubit.dart';
import 'package:bookia/features/place_order/presentation/ui/widgets/bottom_sheet.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class PlaceOrderScreen extends StatefulWidget {
  const new({super.key});

  @override
  State<PlaceOrderScreen> createState() => _PlaceOrderScreenState();
}

class _PlaceOrderScreenState extends State<PlaceOrderScreen> {
  final _fullNameController = TextEditingController();

  final _addressController = TextEditingController();

  final _phoneController = TextEditingController();

  final _governmentController = TextEditingController();

  final _governorate = TextEditingController();

  @override
  void dispose() {
    _fullNameController.dispose();
    _addressController.dispose();
    _phoneController.dispose();
    _governmentController.dispose();
    _governorate.dispose();
    super.dispose();
  }

  List <String>? governments ; 

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: 22.0.w),
        child: SafeArea(
          bottom: true,
          child: Stack(
            fit: StackFit.expand,
            children: [
              Column(
                children: [
                  12.verticalSpace,
                  const ArrowBack(),
                  21.verticalSpace,
                  Align(
                    alignment: Alignment.centerLeft,
                    child: Text(
                      "Place Your Order",
                      style: AppTextStyle.f30Regular,
                    ),
                  ),
                  Text(
                    "Don't worry! It occurs. Please enter the email\naddress linked with your account.",
                    style: AppTextStyle.f16grayRegular,
                  ),
                  25.verticalSpace,
                  TextFormField(
                    onTapOutside: (event) {
                      FocusManager.instance.primaryFocus?.unfocus();
                    },
                    validator: (value) {
                      final v = value?.trim() ?? '';
                      if (v.isEmpty) return 'full name required';
                      return null;
                    },
                    controller: _fullNameController,
                    decoration: InputDecoration(
                      fillColor: Colors.white,
                      filled: true,
                      enabledBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(8),
                        borderSide: BorderSide(color: AppColors.border),
                      ),
                      focusedBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(8),
                        borderSide: BorderSide(color: AppColors.main),
                      ),
                      errorBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(8),
                        borderSide: BorderSide(color: Colors.red),
                      ),
                      hintText: "Full Name",
                    ),
                  ),
                  12.verticalSpace,
                  TextFormField(
                    onTapOutside: (event) {
                      FocusManager.instance.primaryFocus?.unfocus();
                    },
                    validator: (value) {
                      final v = value?.trim() ?? '';
                      if (v.isEmpty) return 'Address required';
                      if (value!.length < 13)
                        return 'address should be at least 13 charchater';
                      return null;
                    },
                    controller: _addressController,
                    decoration: InputDecoration(
                      fillColor: Colors.white,
                      filled: true,
                      enabledBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(8),
                        borderSide: BorderSide(color: AppColors.border),
                      ),
                      focusedBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(8),
                        borderSide: BorderSide(color: AppColors.main),
                      ),
                      errorBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(8),
                        borderSide: BorderSide(color: Colors.red),
                      ),
                      hintText: "Address",
                    ),
                  ),
                  12.verticalSpace,
                  TextFormField(
                    onTapOutside: (event) {
                      FocusManager.instance.primaryFocus?.unfocus();
                    },
                    validator: (value) {
                      final v = value?.trim() ?? '';
                      if (v.isEmpty) return 'Phone number required';
                      if (value!.length < 6)
                        return 'phone number should be at least 6 charchater';
                      return null;
                    },
                    controller: _phoneController,
                    decoration: InputDecoration(
                      fillColor: Colors.white,
                      filled: true,
                      enabledBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(8),
                        borderSide: BorderSide(color: AppColors.border),
                      ),
                      focusedBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(8),
                        borderSide: BorderSide(color: AppColors.main),
                      ),
                      errorBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(8),
                        borderSide: BorderSide(color: Colors.red),
                      ),
                      hintText: "Phone",
                    ),
                  ),
                  12.verticalSpace,
                  TextFormField(
                    onTapOutside: (event) {
                      FocusManager.instance.primaryFocus?.unfocus();
                    },
                    onTap: () async {
                      final result = await GovernorateSheet.show(
                        context,
                        selected: _governorate.text.isEmpty
                            ? null
                            : _governorate.text,
                        // item: 
                      );
                      if (result != null) _governorate.text = result;
                    },
                    validator: (value) {
                      final v = value?.trim() ?? '';
                      if (v.isEmpty) return 'Address required';
                      return null;
                    },
                    controller: _governmentController,
                    decoration: InputDecoration(
                      fillColor: Colors.white,
                      filled: true,
                      enabledBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(8),
                        borderSide: BorderSide(color: AppColors.border),
                      ),
                      focusedBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(8),
                        borderSide: BorderSide(color: AppColors.main),
                      ),
                      errorBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(8),
                        borderSide: BorderSide(color: Colors.red),
                      ),
                      hintText: "Gavernment",
                      suffixIcon: UnconstrainedBox(
                        child: Image.asset(
                          "assets/icons/Vector.png",
                          width: 16.w,
                          height: 16.h,
                          fit: BoxFit.contain,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
              Positioned(
                bottom: 4,
                left: 0,
                right: 0,
                child: AppButton(text: "Submit Order"),
              ),
              Positioned(
                left: 0,
                right: 0,
                bottom: 13.h + 56.h,
                child: Container(
                  margin: EdgeInsets.symmetric(horizontal: 15.w),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text("Total", style: AppTextStyle.f20gray700),
                      BlocBuilder<PlaceOrderCubit, PlaceOrderState>(
                        builder: (context, state) {
                          if (state is GetOrderLaoding) {
                            return Text(
                              "\$",
                              style: AppTextStyle.f20regular.copyWith(
                                fontWeight: FontWeight(700),
                              ),
                            );
                          } else if (state is GetOrderSuccess) {
                            return Text(
                              "\$${state.total?.data?.total}",
                              style: AppTextStyle.f20regular.copyWith(
                                fontWeight: FontWeight(700),
                              ),
                            );
                          } else if (state is GetOrderError) {
                            return Text(
                              "\$ErS",
                              style: AppTextStyle.f20regular.copyWith(
                                fontWeight: FontWeight(700),
                              ),
                            );
                          }
                          return Text(
                            "\$Er",
                            style: AppTextStyle.f20regular.copyWith(
                              fontWeight: FontWeight(700),
                            ),
                          );
                        },
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
