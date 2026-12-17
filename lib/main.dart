import 'dart:async';
import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get_it/get_it.dart';
import 'package:dio/dio.dart';
import 'package:path/path.dart' as p;
import 'package:sqflite/sqflite.dart';
import 'features/visits/data/api.dart';
import 'features/visits/data/store.dart';
import 'features/visits/data/camera.dart';
import 'features/visits/domain/sync.dart';
import 'features/visits/domain/visit.dart';
import 'features/visits/presentation/blocs.dart';
import 'features/visits/presentation/state.dart';
import 'features/visits/presentation/home.dart';

final di = GetIt.instance;
bool connected(List<ConnectivityResult> results) =>
    results.any((r) => r != ConnectivityResult.none);
Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  try {
    final db = await Store.open(p.join(await getDatabasesPath(), 'journal.db'));
    final dio = Dio(
      BaseOptions(
        baseUrl: 'https://visits.invalid',
        connectTimeout: const Duration(seconds: 10),
        receiveTimeout: const Duration(seconds: 30),
      ),
    )..httpClientAdapter = Stub();
    di.registerSingleton<Journal>(db);
    di.registerSingleton<Gateway>(Api(dio));
    di.registerSingleton(Camera());
    final online = connected(await Connectivity().checkConnectivity());
    runApp(
      MultiRepositoryProvider(
        providers: [
          RepositoryProvider<Journal>.value(value: db),
          RepositoryProvider.value(value: di<Camera>()),
        ],
        child: MultiBlocProvider(
          providers: [
            BlocProvider(create: (_) => VisitsBloc(db)),
            BlocProvider(
              lazy: false,
              create:
                  (_) => SyncBloc(
                    SyncService(di<Journal>(), di<Gateway>()),
                    online,
                  ),
            ),
          ],
          child: FieldApp(db),
        ),
      ),
    );
  } catch (_) {
    runApp(
      const MaterialApp(
        home: Scaffold(
          body: Center(
            child: Text(
              'Unable to open Field Notes. Check storage and reopen.',
            ),
          ),
        ),
      ),
    );
  }
}

class FieldApp extends StatefulWidget {
  const FieldApp(this.store, {super.key});
  final Store store;
  @override
  State<FieldApp> createState() => _FieldAppState();
}

class _FieldAppState extends State<FieldApp> {
  late final AppLifecycleListener lifecycle;
  late final StreamSubscription<List<ConnectivityResult>> network;
  late final Timer clock;
  DateTime day = DateTime.now();
  void changed(List<ConnectivityResult> results) {
    if (mounted) context.read<SyncBloc>().add(Network(connected(results)));
  }

  @override
  void initState() {
    super.initState();
    network = Connectivity().onConnectivityChanged.listen(changed);
    lifecycle = AppLifecycleListener(
      onResume: () {
        widget.store.refresh();
        Connectivity().checkConnectivity().then(changed);
      },
    );
    clock = Timer.periodic(const Duration(seconds: 1), (_) {
      if (!DateUtils.isSameDay(day, DateTime.now())) {
        day = DateTime.now();
        widget.store.refresh();
      }
    });
  }

  @override
  void dispose() {
    clock.cancel();
    network.cancel();
    lifecycle.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => MaterialApp(
    debugShowCheckedModeBanner: false,
    title: 'Field Notes',
    theme: ThemeData(
      useMaterial3: true,
      scaffoldBackgroundColor: paper,
      colorScheme: ColorScheme.fromSeed(
        seedColor: teal,
        primary: teal,
        surface: Colors.white,
        onSurface: navy,
      ),
      appBarTheme: const AppBarTheme(
        backgroundColor: paper,
        foregroundColor: navy,
        scrolledUnderElevation: 0,
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: Colors.white,
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(14)),
      ),
      filledButtonTheme: FilledButtonThemeData(
        style: FilledButton.styleFrom(
          minimumSize: const Size.fromHeight(54),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
          textStyle: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
        ),
      ),
    ),
    home: const Home(),
  );
}
