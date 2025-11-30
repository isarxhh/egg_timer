import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'egg_types.dart';
import 'timer_page.dart';
import 'theme_provider.dart';
import 'package:provider/provider.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  List<EggType> eggs = defaultEggTypes;

  @override
  void initState() {
    super.initState();
  }

  void openCustomSheet() async {
    final result = await showModalBottomSheet<Map<String, dynamic>>(
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
      ),

      builder: (context) {
        final TextEditingController nameC = TextEditingController();
        final TextEditingController minC = TextEditingController();
        return Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                'Create Custom Timer',
                style: Theme.of(context).textTheme.titleLarge,
              ),
              const SizedBox(height: 12),
              TextField(
                controller: nameC,
                decoration: const InputDecoration(labelText: 'Name'),
              ),
              const SizedBox(height: 8),
              TextField(
                controller: minC,
                keyboardType: TextInputType.number,
                decoration: const InputDecoration(labelText: 'Minutes'),
              ),
              const SizedBox(height: 16),
              ElevatedButton(
                onPressed: () {
                  final name = nameC.text.trim();
                  final mins = int.tryParse(minC.text.trim()) ?? 0;
                  if (name.isEmpty || mins <= 0) return;
                  Navigator.pop(context, {'name': name, 'secs': mins * 60});
                },
                child: const Text('Save & Start'),
              ),
            ],
          ),
        );
      },
    );

    if (result != null) {
      if (!mounted) return;
      final custom = EggType(
        id: 'custom_${DateTime.now().millisecondsSinceEpoch}',
        name: result['name'],
        seconds: result['secs'],
        asset: 'assets/eggs/egg_fullyhard.png',
        assets: 'assets/eggs/egg_fullyhard.svg',
      );
      Navigator.push(
        context,
        MaterialPageRoute(builder: (_) => TimerPage(eggType: custom)),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Provider.of<ThemeProvider>(context);
    return Scaffold(
      appBar: PreferredSize(
        preferredSize: const Size.fromHeight(120),
        child: AppBar(
          centerTitle: true,
          flexibleSpace: const Padding(padding: EdgeInsets.only(top:18),
          child: Align(
            alignment: Alignment.center,
            child: Text(
              'Egg Timer',
              style: TextStyle(
                fontFamily: 'Schoolbell',
                fontSize: 52,
              ),
            ),
          ),),
          actions: [
            IconButton(
              onPressed: () => theme.toggle(),
              icon: Icon(theme.isDark ? Icons.wb_sunny : Icons.nights_stay),
            ),
          ],
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          children: [
            Expanded(
              child: ListView.builder(
                itemCount: eggs.length,
                itemBuilder: (context, i) {
                  final egg = eggs[i];
                  return Padding(
                    padding: const EdgeInsets.symmetric(vertical: 8.0),
                    child: GestureDetector(
                      onTap: () => Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => TimerPage(eggType: egg),
                        ),
                      ),
                      child: Card(
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(14),
                        ),
                        child: Padding(
                          padding: const EdgeInsets.all(14.0),
                          child: Row(
                            children: [
                              Container(
                                width: 64,
                                height: 64,
                                padding: const EdgeInsets.all(8),
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(12),
                                  color: Theme.of(context).cardColor,
                                ),
                                child: SvgPicture.asset(
                                  egg.assets,
                                  width: 48,
                                  height: 48,
                                ),
                              ),
                              const SizedBox(width: 12),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      egg.name,
                                      style: TextStyle(
                                        fontSize: 18,
                                        fontWeight: FontWeight.w600,
                                        color: Colors.black87,
                                      ),
                                    ),
                                    const SizedBox(height: 6),
                                    Text(
                                      '${(egg.seconds / 60).toStringAsFixed(0)} min',
                                      style: Theme.of(
                                        context,
                                      ).textTheme.bodySmall,
                                    ),
                                  ],
                                ),
                              ),
                              const Icon(Icons.play_arrow_rounded),
                            ],
                          ),
                        ),
                      ),
                    ),
                  );
                },
              ),
            ),
            Row(
              children: [
                Expanded(
                  child: ElevatedButton.icon(
                    onPressed: openCustomSheet,
                    icon: const Icon(Icons.add),
                    label: const Text('Custom Timer'),
                    style: ElevatedButton.styleFrom(
                      padding: const EdgeInsets.symmetric(vertical: 16),
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
