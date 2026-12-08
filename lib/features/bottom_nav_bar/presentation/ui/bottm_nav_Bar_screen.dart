import 'package:bookia/core/theme/app_colors.dart';
import 'package:bookia/features/cart/presentation/cubit/add_to_cart_cubit.dart';
import 'package:bookia/features/cart/presentation/cubit/cubit/update_cart_cubit.dart';
import 'package:bookia/features/cart/presentation/cubit/remove_from_cart_cubit.dart';
import 'package:bookia/features/cart/presentation/ui/cart_screen.dart';
import 'package:bookia/features/home/presentation/cubit/cubit/slider_cubit.dart';
import 'package:bookia/features/home/presentation/cubit/home_cubit.dart';
import 'package:bookia/features/home/presentation/ui/home_screen.dart';
import 'package:bookia/features/profile/presentation/cubit/profile_cubit.dart';
import 'package:bookia/features/profile/presentation/ui/profile_screen.dart';
import 'package:bookia/features/wishlist/presentation/cubit/cubit/add_to_wishlist_cubit.dart';
import 'package:bookia/features/wishlist/presentation/cubit/cubit/remove_from_wishlist_cubit.dart';
import 'package:bookia/features/wishlist/presentation/cubit/wishlist_cubit.dart';
import 'package:bookia/features/wishlist/presentation/ui/wishlist_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

// ignore: must_be_immutable
class BottmNavBarScreen extends StatefulWidget {
  const new({super.key});

  @override
  State<BottmNavBarScreen> createState() => _BottmNavBarScreenState();
}

class _BottmNavBarScreenState extends State<BottmNavBarScreen> {
  int index = 0;
  List<Widget> screens = [
    // داخل قائمة الشاشات في BottomNavBarScreen
    MultiBlocProvider(
      providers: [
        BlocProvider(create: (_) => HomeCubit()..getBestSellerBooks()),
        BlocProvider(create: (_) => SliderCubit()..getSlider()),
        BlocProvider(create: (_) => AddToWishlistCubit()),
      ],
      child: HomeScreen(),
    ),
    MultiBlocProvider(
      providers: [
        BlocProvider(create: (_) => WishlistCubit()..wishlist()),
        BlocProvider(create: (_) => RemoveFromWishlistCubit()),
      ],
      child: WishlistScreen(),
    ),
    MultiBlocProvider(
      providers: [
        BlocProvider(create: (_) => AddToCartCubit()..cart()),
        BlocProvider(create: (_) => UpdateCartCubit()),
        BlocProvider(create: (_) => RemoveFromCartCubit()),
      ],
      child: CartScreen(),
    ),
    BlocProvider(
      create: (context) => ProfileCubit()..getProfile(),
      child: ProfileScreen(),
    ),
  ];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: IndexedStack(index: index, children: screens),
      bottomNavigationBar: BottomNavigationBar(
        type: BottomNavigationBarType.fixed,
        selectedItemColor: AppColors.main,
        currentIndex: index,
        onTap: (value) {
          setState(() {
            index = value;
          });
        },
        items: [
          BottomNavigationBarItem(
            icon: Icon(Icons.home),
            activeIcon: Icon(Icons.home, color: AppColors.main),
            label: "",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.bookmark),
            activeIcon: Icon(Icons.bookmark, color: AppColors.main),
            label: "",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.shopping_cart),
            activeIcon: Icon(Icons.shopping_cart, color: AppColors.main),
            label: "",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.person),
            activeIcon: Icon(Icons.person, color: AppColors.main),
            label: "",
          ),
        ],
        backgroundColor: AppColors.containerLightTheme,
      ),
    );
  }
}
