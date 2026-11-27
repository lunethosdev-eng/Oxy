import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'presentation/bloc/anime_cubit.dart';
import 'presentation/views/home_view.dart';

void main() {
  runApp(const OxyApp());
}

class OxyApp extends StatelessWidget {
  const OxyApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => AnimeCubit()..fetchLatestEpisodes(),
      child: MaterialApp(
        title: 'Oxy Anime',
        debugShowCheckedModeBanner: false,
        theme: ThemeData(
          brightness: Brightness.dark,
          useMaterial3: true,
          fontFamily: 'SF Pro Display', // Tipografía similar a iOS
        ),
        home: const HomeView(),
      ),
    );
  }
}
