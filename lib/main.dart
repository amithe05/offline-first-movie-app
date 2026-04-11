import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:offline_first_movie_app/features/users/presentation/bloc/user_bloc.dart';
import 'package:offline_first_movie_app/features/users/presentation/bloc/user_event.dart';
import 'package:offline_first_movie_app/features/users/presentation/screens/user_screens.dart';
import 'injection_container.dart' as di;

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await di.init();

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Offline Movie App',
      debugShowCheckedModeBanner: false,
      home: BlocProvider(
        create: (_) => di.sl<UserBloc>()..add(FetchUsers()),
        child: const UsersScreen(),
      ),
    );
  }
}
