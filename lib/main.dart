import 'package:device_preview/device_preview.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'core/helper/cash_helper.dart';
import 'featuers/auth/view/screens/login_screen.dart';
import 'featuers/cart/cubit/cart_cubit.dart';
import 'featuers/cart/data/cart_data.dart';
import 'featuers/favorite/cubit/fav_state_cubit.dart';
import 'featuers/home/cubit/lap_cubit.dart';
import 'featuers/home/profile/cubit/profile_cubit.dart';

main() async {
  CartData data = CartData();

  WidgetsFlutterBinding.ensureInitialized();
  await Cash.init();

  runApp(DevicePreview(
      enabled: !kReleaseMode, builder: (context) => const MyApp()));
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
        providers: [
          BlocProvider(create: (_) => LapCubit()),
          BlocProvider(create: (_) => FavoritesCubit()),
          BlocProvider(create: (_) => CartCubit()),
          BlocProvider(create: (_) => ProfileCubit()),
        ],
        child: MaterialApp(
          useInheritedMediaQuery: true,
          locale: DevicePreview.locale(context),
          builder: DevicePreview.appBuilder,
          home: LoginScreen(),
        ));
  }
}
