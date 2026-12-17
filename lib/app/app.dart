import 'dart:async';
import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../core/network/connectivity.dart';
import '../features/visits/data/store.dart';
import '../features/visits/presentation/blocs.dart';
import '../features/visits/presentation/home.dart';
import '../features/visits/presentation/state.dart';
import 'theme/app_theme.dart';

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
    theme: buildTheme(),
    home: const Home(),
  );
}
