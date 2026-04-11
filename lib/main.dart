import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:offline_first_movie_app/core/sync/sync_service.dart';
import 'package:offline_first_movie_app/features/users/presentation/bloc/user_bloc.dart';
import 'package:offline_first_movie_app/features/users/presentation/bloc/user_event.dart';
import 'package:offline_first_movie_app/features/users/presentation/screens/user_screens.dart';
import 'package:workmanager/workmanager.dart';
import 'injection_container.dart' as di;

void callbackDispatcher() {
  Workmanager().executeTask((task, inputData) async {
    await di.sl<SyncService>().syncUsers();

    return Future.value(true);
  });
}

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await dotenv.load(fileName: ".env");

  await di.init();

  await Workmanager().initialize(callbackDispatcher);

  Workmanager().registerPeriodicTask(
    "syncTask",
    "syncUsersTask",
    frequency: const Duration(minutes: 15),
  );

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
