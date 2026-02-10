// main.dart da
import 'package:zelox_app/cubit/basket_cubit/basket_cubit_cubit.dart';
import 'package:zelox_app/cubit/detail_cubit/detail_cubit.dart';
import 'package:zelox_app/cubit/home_cubit.dart';
import 'package:zelox_app/screens/home_screens.dart';
import 'package:zelox_app/service/api_service.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

void main(){
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider<HomeCubit>(
          create: (_) => HomeCubit(ApiService())..fetchClothes(),
        ),
        BlocProvider<DetailCubit>(
          create: (_) => DetailCubit(),
        ),
        BlocProvider<BasketCubit>(
          create: (_) => BasketCubit(),
        ),
      ],
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        theme: ThemeData.light(),
        home: HomeScreens(),
      ),
    );
  }
}