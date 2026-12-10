import 'package:flutter/material.dart';
import 'data.dart';

void main() => runApp(const SkillShowcaseApp());

class SkillShowcaseApp extends StatefulWidget {
  const SkillShowcaseApp({super.key});
  @override
  State<SkillShowcaseApp> createState() => _SkillShowcaseAppState();
}

class _SkillShowcaseAppState extends State<SkillShowcaseApp> {
  ThemeMode _mode = ThemeMode.light;
  String _query = '';
  final Set<String> _favourites = {};
  int _counter = 0;

  List<SkillCategory> get _filtered {
    final q = _query.trim().toLowerCase();
    if (q.isEmpty) return categories;
    return categories
        .map((c) => SkillCategory(
            c.name, c.skills.where((s) => s.toLowerCase().contains(q)).toList()))
        .where((c) => c.skills.isNotEmpty)
        .toList();
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Skill Showcase',
      theme: ThemeData(useMaterial3: true, colorSchemeSeed: Colors.indigo),
      darkTheme: ThemeData.dark(useMaterial3: true)
          .copyWith(colorScheme: ColorScheme.fromSeed(
              seedColor: Colors.indigo, brightness: Brightness.dark)),
      themeMode: _mode,
      home: Scaffold(
        appBar: AppBar(
          title: const Text('Skill Showcase'),
          actions: [
            Center(child: Text('★ ${_favourites.length}  ')),
            IconButton(
              icon: Icon(_mode == ThemeMode.dark
                  ? Icons.light_mode
                  : Icons.dark_mode),
              tooltip: 'Toggle theme',
              onPressed: () => setState(() => _mode =
                  _mode == ThemeMode.dark ? ThemeMode.light : ThemeMode.dark),
            ),
          ],
        ),
        body: Column(
          children: [
            Padding(
              padding: const EdgeInsets.all(12),
              child: TextField(
                decoration: const InputDecoration(
                  labelText: 'Search skills',
                  prefixIcon: Icon(Icons.search),
                  border: OutlineInputBorder(),
                ),
                onChanged: (v) => setState(() => _query = v),
              ),
            ),
            Card(
              margin: const EdgeInsets.symmetric(horizontal: 12),
              child: Padding(
                padding: const EdgeInsets.all(12),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text('Counter: $_counter',
                        style: Theme.of(context).textTheme.titleMedium),
                    Row(
                      children: [
                        IconButton(
                            icon: const Icon(Icons.remove),
                            onPressed: () => setState(() => _counter--)),
                        IconButton(
                            icon: const Icon(Icons.add),
                            onPressed: () => setState(() => _counter++)),
                        TextButton(
                            onPressed: () => setState(() => _counter = 0),
                            child: const Text('Reset')),
                      ],
                    ),
                  ],
                ),
              ),
            ),
            Expanded(
              child: ListView(
                children: [
                  for (final category in _filtered) ...[
                    Padding(
                      padding: const EdgeInsets.fromLTRB(16, 16, 16, 4),
                      child: Text(category.name,
                          style: Theme.of(context).textTheme.titleMedium),
                    ),
                    Wrap(
                      spacing: 8,
                      runSpacing: 8,
                      children: [
                        for (final skill in category.skills)
                          Padding(
                            padding: const EdgeInsets.only(left: 12),
                            child: FilterChip(
                              label: Text(skill),
                              selected: _favourites.contains(skill),
                              avatar: _favourites.contains(skill)
                                  ? const Icon(Icons.star, size: 16)
                                  : const Icon(Icons.star_border, size: 16),
                              onSelected: (_) => setState(() {
                                if (_favourites.contains(skill)) {
                                  _favourites.remove(skill);
                                } else {
                                  _favourites.add(skill);
                                }
                              }),
                            ),
                          ),
                      ],
                    ),
                  ],
                  if (_filtered.isEmpty)
                    const Padding(
                      padding: EdgeInsets.all(24),
                      child: Text('No skills match your search.'),
                    ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
