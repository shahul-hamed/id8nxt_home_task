import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get_it/get_it.dart';
import '../../features/visits/data/api.dart';
import '../../features/visits/data/store.dart';
import '../../features/visits/data/camera.dart';
import '../../features/visits/domain/sync.dart';
import '../../features/visits/domain/visit.dart';
import '../../features/visits/presentation/blocs.dart';
import '../../core/database/app_database.dart';
import '../../core/network/client.dart';
import '../../core/network/connectivity.dart';
import '../app.dart';

Future<Widget> createApplication() async {
  final di = GetIt.instance;
  final db = await Store.open(await AppDatabase.defaultPath());
  final dio = createClient();
  di.registerSingleton<Journal>(db);
  di.registerSingleton<Gateway>(Api(dio));
  di.registerSingleton(Camera());
  final online = connected(await Connectivity().checkConnectivity());
  return MultiRepositoryProvider(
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
              (_) =>
                  SyncBloc(SyncService(di<Journal>(), di<Gateway>()), online),
        ),
      ],
      child: FieldApp(db),
    ),
  );
}
