import 'package:bookia/core/routes/app_routes.dart';
import 'package:bookia/features/auth/presntation/cubit/cubit/auth_cubit.dart';
import 'package:bookia/features/auth/presntation/ui/login_screen.dart';
import 'package:bookia/features/auth/presntation/ui/register_screen.dart';
import 'package:bookia/features/book_details/presentation/cubit/book_details_cubit.dart';
import 'package:bookia/features/book_details/presentation/ui/book_details_screen.dart';
import 'package:bookia/features/bottom_nav_bar/presentation/ui/bottm_nav_Bar_screen.dart';
import 'package:bookia/features/cart/presentation/cubit/add_to_cart_cubit.dart';
import 'package:bookia/features/cart/presentation/cubit/cubit/update_cart_cubit.dart';
import 'package:bookia/features/cart/presentation/cubit/remove_from_cart_cubit.dart';
import 'package:bookia/features/cart/presentation/ui/cart_screen.dart';
import 'package:bookia/features/forget_password/presentation/cubit/forget_password_cubit.dart';
import 'package:bookia/features/forget_password/presentation/ui/create_new_password_screen.dart';
import 'package:bookia/features/forget_password/presentation/ui/forget_password_screen.dart';
import 'package:bookia/features/forget_password/presentation/ui/otp_verifcation.dart';
import 'package:bookia/features/forget_password/presentation/ui/password_changed_screen.dart';
import 'package:bookia/features/home/presentation/cubit/cubit/slider_cubit.dart';
import 'package:bookia/features/home/presentation/cubit/home_cubit.dart';
import 'package:bookia/features/home/presentation/ui/home_screen.dart';
import 'package:bookia/features/home/presentation/ui/search_screen.dart';
import 'package:bookia/features/place_order/presentation/cubit/place_order_cubit.dart';
import 'package:bookia/features/place_order/presentation/ui/place_order_screen.dart';
import 'package:bookia/features/profile/presentation/cubit/profile_cubit.dart';
import 'package:bookia/features/profile/presentation/ui/profile_screen.dart';
import 'package:bookia/features/welcome/presentation/ui/welcome_screen.dart';
import 'package:bookia/features/wishlist/presentation/cubit/cubit/add_to_wishlist_cubit.dart';
import 'package:bookia/features/wishlist/presentation/cubit/cubit/remove_from_wishlist_cubit.dart';
import 'package:bookia/features/wishlist/presentation/cubit/wishlist_cubit.dart';
import 'package:bookia/features/wishlist/presentation/ui/wishlist_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class AppRouter {
  static Route? onGenerateRoute(RouteSettings settings) {
    switch (settings.name) {
      case AppRoutes.loginScreen:
        return MaterialPageRoute(
          builder: (_) {
            return BlocProvider(
              create: (context) => AuthCubit(),
              child: LoginScreen(),
            );
          },
        );
      case AppRoutes.welcomeScreen:
        return MaterialPageRoute(builder: (_) => WelcomeScreen());
      case AppRoutes.homeScreen:
        return MaterialPageRoute(
          builder:
              (_) => // داخل قائمة الشاشات في BottomNavBarScreen
              MultiBlocProvider(
                providers: [
                  BlocProvider(
                    create: (_) => HomeCubit()..getBestSellerBooks(),
                  ),
                  BlocProvider(create: (_) => SliderCubit()..getSlider()),
                  BlocProvider(create: (_) => AddToWishlistCubit()),
                ],
                child: HomeScreen(),
              ),
        );
      case AppRoutes.registerScreen:
        return MaterialPageRoute(
          builder: (_) => BlocProvider(
            create: (context) => AuthCubit(),
            child: RegisterScreen(),
          ),
        );
      case AppRoutes.searchScreen:
        return MaterialPageRoute(
          builder: (_) => BlocProvider(
            create: (context) => HomeCubit()..search(""),
            child: SearchScreen(),
          ),
        );
      case AppRoutes.bookDetailsScreen:
        int id = settings.arguments as int;
        return MaterialPageRoute(
          builder: (_) => MultiBlocProvider(
           providers: [
            BlocProvider(create: (_)=>AddToCartCubit()),
            BlocProvider(create: (_)=>BookDetailsCubit()..getDetails(id)),
          ],
           child: BookDetailsScreen(bookId: id,))
        );
      case AppRoutes.bottomNavBarScreen:
        return MaterialPageRoute(builder: (_) => MultiBlocProvider(
          providers: [
            BlocProvider(create: (_)=>WishlistCubit()),
            BlocProvider(create: (_)=>AddToCartCubit()),
          ],
          child: BottmNavBarScreen()));
      case AppRoutes.forgetPasswordScreen:
        return MaterialPageRoute(
          builder: (_) => BlocProvider(
            create: (context) => ForgetPasswordCubit(),
            child: ForgetPasswordScreen(),
          ),
        );
      case AppRoutes.OtpVerifcation:
        return MaterialPageRoute(builder: (_) => OtpVerifcation());
      case AppRoutes.createNewPasswordScreen:
        return MaterialPageRoute(builder: (_) => CreateNewPasswordScreen());
      case AppRoutes.PasswordChangedScreen:
        return MaterialPageRoute(builder: (_) => PasswordChangedScreen());
      case AppRoutes.profileScreen:
        return MaterialPageRoute(
          builder: (_) => BlocProvider(
            create: (context) => ProfileCubit()..getProfile(),
            child: ProfileScreen(),
          ),
        );
      case AppRoutes.cartScreen:
        return MaterialPageRoute(
          builder: (_) => MultiBlocProvider(
           providers: [
            BlocProvider(create: (_)=>AddToCartCubit()..cart()),
            BlocProvider(create: (_)=>UpdateCartCubit()),
            BlocProvider(create: (_)=>RemoveFromCartCubit()),
          ],
           child: CartScreen())
        );
      case AppRoutes.wishlistScreen:
        return MaterialPageRoute(
          builder: (_) => MultiBlocProvider(
           providers: [
            BlocProvider(create: (_)=>WishlistCubit()..wishlist()),
            BlocProvider(create: (_)=>RemoveFromWishlistCubit()),
          ],
           child: WishlistScreen())
        );
      case AppRoutes.placeOrderScreen:
        return MaterialPageRoute(
          builder: (_) => MultiBlocProvider(
            providers: [
              BlocProvider(create: (_)=>PlaceOrderCubit()..getOrder())
            ],
            child: PlaceOrderScreen())
        );
    }
    return null;
  }
}
