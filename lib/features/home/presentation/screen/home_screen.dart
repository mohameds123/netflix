import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:recordednetfixapp/features/home/logic/now_playing_cubit.dart';
import 'package:recordednetfixapp/features/home/logic/popular_cubit.dart';
import 'package:recordednetfixapp/features/home/presentation/widgets/header_widget.dart';
import 'package:recordednetfixapp/features/home/presentation/widgets/now_playing_widget.dart';
import 'package:recordednetfixapp/features/home/presentation/widgets/popular.dart';
import 'package:recordednetfixapp/features/home/presentation/widgets/top_rated.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(create: (context) => NowPlayingCubit()..getNowPlayingMovies()),
        BlocProvider(create: (context) => PopularCubit()..getPopularMovies()),

      ],
      child: Scaffold(
        body: SafeArea(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 12.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                HeaderWidget(),
                SizedBox(height: 32),
                NowPlayingWidget(),
                SizedBox(height: 16),
                PopularWidget(),
                SizedBox(height: 16),
                TopRatedWidget(),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
