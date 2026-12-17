import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../domain/visit.dart';
import 'state.dart';
import 'blocs.dart';

class VisitForm extends StatefulWidget {
  const VisitForm({super.key});
  @override
  State<VisitForm> createState() => _VisitFormState();
}

class _VisitFormState extends State<VisitForm> {
  final key = GlobalKey<FormState>();
  String shop = '', note = '';
  Outcome? outcome;

  @override
  Widget build(BuildContext context) => BlocConsumer<LogVisitBloc, ViewState>(
    listener: (context, s) {
      if (s.saved) Navigator.pop(context, true);
    },
    builder: (context, s) {
      final bloc = context.read<LogVisitBloc>();
      return PopScope<bool>(
        canPop:
            !s.busy &&
            shop.isEmpty &&
            note.isEmpty &&
            outcome == null &&
            s.photos == null,
        onPopInvokedWithResult: (didPop, _) async {
          if (didPop || s.busy) return;
          final discard = await showDialog<bool>(
            context: context,
            builder:
                (c) => AlertDialog(
                  title: const Text('Discard visit?'),
                  content: const Text('Your changes have not been saved.'),
                  actions: [
                    TextButton(
                      onPressed: () => Navigator.pop(c, false),
                      child: const Text('Keep editing'),
                    ),
                    TextButton(
                      onPressed: () => Navigator.pop(c, true),
                      child: const Text('Discard'),
                    ),
                  ],
                ),
          );
          if (discard == true && context.mounted) Navigator.pop(context);
        },
        child: Scaffold(
          appBar: AppBar(title: const Text('Log visit')),
          body: SafeArea(
            child: AbsorbPointer(
              absorbing: s.busy,
              child: Form(
                key: key,
                child: ListView(
                  padding: const EdgeInsets.all(20),
                  children: [
                    TextFormField(
                      decoration: const InputDecoration(
                        labelText: 'Shop name *',
                        prefixIcon: Icon(Icons.storefront_outlined),
                      ),
                      textCapitalization: TextCapitalization.words,
                      maxLength: 100,
                      onChanged: (v) => setState(() => shop = v),
                      validator:
                          (v) => v!.trim().isEmpty ? 'Enter a shop name' : null,
                    ),
                    DropdownButtonFormField<Outcome>(
                      decoration: const InputDecoration(
                        labelText: 'Visit outcome *',
                      ),
                      items: [
                        for (final o in Outcome.values)
                          DropdownMenuItem(value: o, child: Text(o.label)),
                      ],
                      onChanged: (v) => setState(() => outcome = v),
                      validator: (v) => v == null ? 'Choose an outcome' : null,
                    ),
                    const SizedBox(height: 22),
                    TextFormField(
                      decoration: const InputDecoration(
                        labelText: 'Note (optional)',
                        alignLabelWithHint: true,
                      ),
                      maxLines: 3,
                      maxLength: 500,
                      onChanged: (v) => setState(() => note = v),
                    ),
                    Row(
                      children: [
                        const Expanded(
                          child: Text(
                            'Shop front photo (optional)',
                            style: TextStyle(
                              fontWeight: FontWeight.bold,
                              fontSize: 16,
                            ),
                          ),
                        ),
                        if (s.photos != null)
                          IconButton(
                            tooltip: 'Remove photo',
                            onPressed: () => bloc.add(const Remove()),
                            icon: const Icon(Icons.delete_outline),
                          ),
                      ],
                    ),
                    if (s.photos != null)
                      ClipRRect(
                        borderRadius: BorderRadius.circular(16),
                        child: Image.memory(
                          s.photos!.image,
                          height: 156,
                          fit: BoxFit.cover,
                        ),
                      ),
                    const SizedBox(height: 12),
                    Row(
                      children: [
                        for (final camera in [true, false])
                          Expanded(
                            child: Padding(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 3,
                              ),
                              child: OutlinedButton.icon(
                                onPressed: () => bloc.add(Pick(camera)),
                                icon: Icon(
                                  camera
                                      ? Icons.photo_camera_outlined
                                      : Icons.image_outlined,
                                ),
                                label: Text(camera ? 'Camera' : 'Gallery'),
                              ),
                            ),
                          ),
                      ],
                    ),
                    if (s.error != null)
                      Text(
                        s.error!,
                        style: TextStyle(
                          color: Theme.of(context).colorScheme.error,
                        ),
                      ),
                    const SizedBox(height: 26),
                    FilledButton(
                      onPressed:
                          s.busy
                              ? null
                              : () {
                                if (key.currentState!.validate()) {
                                  bloc.add(Submit(shop, outcome!, note));
                                }
                              },
                      child: Text(s.busy ? 'Working…' : 'Save visit'),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      );
    },
  );
}
