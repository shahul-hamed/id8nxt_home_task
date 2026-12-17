import 'dart:typed_data';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/intl.dart';
import '../domain/visit.dart';
import '../data/camera.dart';
import 'blocs.dart';
import 'state.dart';
import 'form.dart';

const navy = Color(0xff16324f),
    teal = Color(0xff00796b),
    paper = Color(0xfff5f7fa);
const bold = TextStyle(fontWeight: FontWeight.w700);

class Home extends StatefulWidget {
  const Home({super.key});
  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) async {
      final recovered = await context
          .read<Camera>()
          .pick(null)
          .catchError((_) => null);
      if (mounted && recovered != null) open(recovered);
    });
  }

  Future<void> open([Photos? recovered]) async {
    final bloc = LogVisitBloc(
      context.read<Journal>(),
      context.read<Camera>(),
      recovered: recovered,
    );
    final saved = await Navigator.push<bool>(
      context,
      MaterialPageRoute(
        builder:
            (_) => BlocProvider(create: (_) => bloc, child: const VisitForm()),
      ),
    );
    if (mounted && saved == true) {
      context.read<SyncBloc>().add(const Sync());
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Visit saved on this device'),
          duration: Duration(seconds: 2),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final state = context.watch<VisitsBloc>().state;
    final sync = context.watch<SyncBloc>().state;
    final rows = state.entries ?? [];
    final done = rows.where((r) => r.visit.status == Status.synced).length;
    void retry([String? id]) =>
        context.read<SyncBloc>().add(Sync(manual: true, id: id));
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(20, 16, 20, 12),
          child: Column(
            children: [
              Row(
                children: [
                  const Icon(Icons.layers_rounded, color: teal),
                  const SizedBox(width: 8),
                  const Text(
                    'FIELD NOTES',
                    style: TextStyle(
                      color: teal,
                      fontWeight: FontWeight.w800,
                      letterSpacing: 2,
                      fontSize: 12,
                    ),
                  ),
                  const Spacer(),
                  IconButton.filledTonal(
                    tooltip: 'Sync all',
                    onPressed: sync.online && !sync.busy ? () => retry() : null,
                    icon: const Icon(Icons.sync_rounded),
                  ),
                ],
              ),
              Align(
                alignment: Alignment.centerLeft,
                child: Text(
                  "Today’s visits",
                  style: Theme.of(context).textTheme.headlineLarge?.copyWith(
                    fontWeight: FontWeight.w800,
                    letterSpacing: -1,
                  ),
                ),
              ),
              Align(
                alignment: Alignment.centerLeft,
                child: Text(
                  DateFormat('EEEE, d MMMM yyyy').format(DateTime.now()),
                ),
              ),
              const SizedBox(height: 20),
              Container(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(22),
                  gradient: const LinearGradient(
                    colors: [navy, Color(0xff185566)],
                  ),
                ),
                padding: const EdgeInsets.symmetric(vertical: 20),
                child: Row(
                  children: [
                    metric(rows.length, 'Visits'),
                    metric(done, 'Synced'),
                    metric(rows.length - done, 'To sync'),
                  ],
                ),
              ),
              if (!sync.online || sync.error != null)
                Padding(
                  padding: const EdgeInsets.only(top: 12),
                  child: Row(
                    children: [
                      const Icon(Icons.cloud_off_outlined, size: 18),
                      const SizedBox(width: 8),
                      Expanded(
                        child: Text(
                          !sync.online
                              ? 'Offline · Visits stay on this device'
                              : sync.error!,
                        ),
                      ),
                    ],
                  ),
                ),
              Expanded(
                child:
                    state.error != null
                        ? Center(child: Text(state.error!))
                        : state.entries == null
                        ? const Center(child: CircularProgressIndicator())
                        : rows.isEmpty
                        ? const Center(
                          child: SingleChildScrollView(
                            child: Column(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                CircleAvatar(
                                  radius: 42,
                                  backgroundColor: Color(0xffdcf3ef),
                                  child: Icon(
                                    Icons.storefront_outlined,
                                    size: 42,
                                    color: teal,
                                  ),
                                ),
                                SizedBox(height: 18),
                                Text(
                                  'No visits yet',
                                  style: TextStyle(
                                    fontWeight: FontWeight.bold,
                                    fontSize: 21,
                                  ),
                                ),
                                SizedBox(height: 6),
                                Text(
                                  'Log your first shop visit to get started.',
                                  textAlign: TextAlign.center,
                                ),
                              ],
                            ),
                          ),
                        )
                        : ListView.separated(
                          padding: const EdgeInsets.symmetric(vertical: 18),
                          itemCount: rows.length,
                          separatorBuilder:
                              (_, _) => const SizedBox(height: 12),
                          itemBuilder:
                              (_, i) => VisitCard(
                                key: ValueKey(rows[i].visit.id),
                                entry: rows[i],
                                retry:
                                    sync.online
                                        ? () => retry(rows[i].visit.id)
                                        : null,
                              ),
                        ),
              ),
              FilledButton.icon(
                onPressed: () => open(),
                icon: const Icon(Icons.add),
                label: const Text('Log visit'),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget metric(int count, String label) => Expanded(
    child: Column(
      children: [
        Text(
          '$count',
          style: const TextStyle(
            fontSize: 28,
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
        ),
        Text(label, style: const TextStyle(color: Color(0xffd3ecec))),
      ],
    ),
  );
}

class VisitCard extends StatelessWidget {
  const VisitCard({super.key, required this.entry, this.retry});
  final Entry entry;
  final VoidCallback? retry;
  @override
  Widget build(BuildContext context) {
    final v = entry.visit;
    final (label, color, icon) = switch (v.status) {
      Status.pending => ('Pending', const Color(0xff905400), Icons.schedule),
      Status.synced => ('Synced', teal, Icons.cloud_done_outlined),
      Status.syncing => ('Syncing', Colors.blue.shade800, Icons.sync),
      Status.failed => ('Failed', Colors.red.shade800, Icons.error_outline),
    };
    return Material(
      color: Colors.white,
      borderRadius: BorderRadius.circular(18),
      clipBehavior: Clip.antiAlias,
      child: ExpansionTile(
        shape: const Border(),
        collapsedShape: const Border(),
        tilePadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
        leading:
            entry.thumb == null
                ? const SizedBox.square(
                  dimension: 54,
                  child: CircleAvatar(
                    backgroundColor: paper,
                    child: Icon(Icons.storefront_outlined, color: teal),
                  ),
                )
                : ClipRRect(
                  borderRadius: BorderRadius.circular(12),
                  child: Image.memory(
                    entry.thumb!,
                    width: 54,
                    height: 54,
                    fit: BoxFit.cover,
                  ),
                ),
        title: Text(
          v.shop,
          style: bold,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
        ),
        subtitle: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(v.outcome.label),
            if (v.note.isNotEmpty)
              Text(v.note, maxLines: 1, overflow: TextOverflow.ellipsis),
            const SizedBox(height: 5),
            Wrap(
              spacing: 10,
              children: [
                Text(
                  DateFormat.jm().format(
                    DateTime.fromMillisecondsSinceEpoch(v.created),
                  ),
                  style: const TextStyle(fontSize: 12),
                ),
                Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(icon, color: color, size: 16),
                    Text(
                      ' $label',
                      style: TextStyle(
                        color: color,
                        fontWeight: FontWeight.w600,
                        fontSize: 12,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ],
        ),
        childrenPadding: const EdgeInsets.all(14),
        children: [
          if (v.status == Status.failed)
            TextButton.icon(
              onPressed: retry,
              icon: const Icon(Icons.refresh),
              label: Text('Retry · ${v.error}'),
            ),
          Text(v.shop, style: bold),
          if (v.note.isNotEmpty) Text(v.note),
          const SizedBox(height: 12),
          if (entry.thumb != null)
            Builder(
              builder:
                  (context) => FutureBuilder<Uint8List?>(
                    future: context.read<Journal>().photo(v.id),
                    builder:
                        (_, s) =>
                            s.hasData
                                ? Image.memory(s.data!, cacheWidth: 800)
                                : Text(
                                  s.hasError ? 'Photo unavailable' : 'Loading…',
                                ),
                  ),
            ),
        ],
      ),
    );
  }
}
