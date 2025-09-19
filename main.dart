import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:url_launcher/url_launcher.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const PediCareApp());
}

class PediCareApp extends StatefulWidget {
  const PediCareApp({super.key});
  @override
  State<PediCareApp> createState() => _PediCareAppState();
}

class _PediCareAppState extends State<PediCareApp> {
  ThemeMode _mode = ThemeMode.system;

  @override
  void initState() {
    super.initState();
    _loadTheme();
  }

  Future<void> _loadTheme() async {
    final sp = await SharedPreferences.getInstance();
    final dark = sp.getBool('dark') ?? false;
    setState(() => _mode = dark ? ThemeMode.dark : ThemeMode.light);
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'PediCare',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF14B8A6)), useMaterial3: true),
      darkTheme: ThemeData.dark(useMaterial3: true).copyWith(
        colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF14B8A6), brightness: Brightness.dark)
      ),
      themeMode: _mode,
      routes: {
        '/': (_) => HomePage(onChangeTheme: (m) => setState(() => _mode = m)),
        '/categories': (_) => const CategoriesPage(),
        '/videos': (_) => const VideoPage(),
        '/settings': (_) => SettingsPage(onChangeTheme: (m) => setState(() => _mode = m)),
        '/alat': (_) => const AlatP3KPage(),
      },
      onGenerateRoute: (settings) {
        if (settings.name == '/detail') {
          final Topic t = settings.arguments as Topic;
          return MaterialPageRoute(builder: (_) => DetailPage(topic: t));
        }
        if (settings.name == '/category') {
          final String cat = settings.arguments as String;
          return MaterialPageRoute(builder: (_) => CategoryListPage(category: cat));
        }
        return null;
      },
    );
  }
}

class Topic {
  final String id;
  final String title;
  final String summary;
  final List<String> symptoms;
  final List<String> steps;
  final String category;
  final IconData icon;
  const Topic({
    required this.id,
    required this.title,
    required this.summary,
    required this.symptoms,
    required this.steps,
    required this.category,
    required this.icon,
  });
}

// ---- Full content ----
const topics = <Topic>[
  Topic(
    id: 'kepala-benjol',
    title: 'Kepala Benjol',
    summary: 'Hematoma setelah benturan kepala.',
    symptoms: ['Benjolan nyeri/bengkak', 'Kemerahan/lebam', 'Sakit kepala'],
    steps: [
      'Kompres dingin 10–20 menit, ulang berkala.',
      'Istirahat, observasi 24–48 jam.',
      'Parasetamol sesuai dosis anak bila perlu.',
      'Waspada tanda bahaya: muntah berulang, mengantuk ekstrem, kejang → ke IGD.'
    ],
    category: 'cedera',
    icon: Icons.health_and_safety,
  ),
  Topic(
    id: 'luka-terjatuh',
    title: 'Luka Terjatuh/Tersayat',
    summary: 'Perawatan luka ringan pada anak prasekolah.',
    symptoms: ['Perubahan kulit, nyeri', 'Bengkak, panas', 'Koreng, eksudat'],
    steps: [
      'Cuci tangan. Bilas luka dengan air mengalir/NaCl 0,9%.',
      'Keringkan, oles salep pelindung bila perlu.',
      'Tutup dengan kasa/plester; ganti 1–2×/hari atau bila basah.',
      'Perdarahan → tekan 10–15 menit tanpa sering dibuka.'
    ],
    category: 'cedera',
    icon: Icons.healing,
  ),
  Topic(
    id: 'luka-bakar-1',
    title: 'Luka Bakar Grade 1',
    summary: 'Superfisial (epidermis).',
    symptoms: ['Kemerahan, bengkak', 'Nyeri, perih', 'Kulit kering'],
    steps: [
      'Aliri air suhu ruang 20 menit (bukan es).',
      'Hindari pasta gigi/pewangi. Gel pendingin bila dianjurkan.',
      'Tutup longgar dengan kasa steril.'
    ],
    category: 'cedera',
    icon: Icons.local_fire_department,
  ),
  Topic(
    id: 'keseleo',
    title: 'Keseleo (Sprain)',
    summary: 'Metode RICE 72 jam pertama.',
    symptoms: ['Nyeri sendi', 'Bengkak, memar', 'Batas gerak'],
    steps: [
      'Rest: istirahat 24–48 jam; jangan diurut.',
      'Ice: kompres es 20–30 menit, 3–5×/hari.',
      'Compression: perban elastis, jangan terlalu ketat.',
      'Elevation: posisi lebih tinggi dari jantung.'
    ],
    category: 'cedera',
    icon: Icons.back_hand,
  ),
  Topic(
    id: 'mimisan',
    title: 'Mimisan (Epistaksis)',
    summary: 'Teknik menekan hidung yang benar.',
    symptoms: ['Darah dari hidung', 'Darah ke tenggorokan (posterior)'],
    steps: [
      'Dudukkan tegak, condongkan kepala ke depan.',
      'Tekan bagian lunak hidung 10–15 menit tanpa lepas.',
      'Kompres dingin di pangkal hidung/dahi (opsional).',
      'Ke dokter bila >20 menit, sering berulang, atau disertai lemas.'
    ],
    category: 'pernapasan',
    icon: Icons.bloodtype,
  ),
  Topic(
    id: 'tersedak',
    title: 'Tersedak',
    summary: 'Benda asing menyumbat jalan napas.',
    symptoms: ['Batuk tiba-tiba', 'Sulit bernapas', 'Memegang leher, kebiruan'],
    steps: [
      'Anjurkan batuk jika masih bisa bicara/bernapas.',
      'Back blows 5× di antara belikat, lanjut abdominal thrusts 5× (jika terlatih).',
      'Ulangi bergantian; panggil ambulans jika tidak berhasil.',
      'Tidak respons/tidak bernapas → mulai CPR.'
    ],
    category: 'pernapasan',
    icon: Icons.restaurant,
  ),
  Topic(
    id: 'tenggelam',
    title: 'Tenggelam',
    summary: 'Gangguan napas akibat cairan di jalan napas.',
    symptoms: ['Panik, megap', 'Kulit pucat/kebiruan', 'Lemas/kebingungan'],
    steps: [
      'Pindahkan ke tempat aman, cek respons & napas.',
      'Buka jalan napas, miringkan bila perlu.',
      'Mulai CPR bila tidak bernapas; hubungi 112/119.',
      'Pantau hingga bantuan datang; posisi pemulihan jika membaik.'
    ],
    category: 'pernapasan',
    icon: Icons.waves,
  ),
  Topic(
    id: 'demam',
    title: 'Demam',
    summary: '>37,5°C; respons infeksi/peradangan.',
    symptoms: ['Suhu >37,5°C', 'Lemas', 'Nafsu makan turun'],
    steps: [
      'Cairan cukup, pakaian longgar.',
      'Rujuk segera bila: <3 bulan ≥38°C; >40°C; 39°C berlanjut; atau disertai kejang.'
    ],
    category: 'gejala-umum',
    icon: Icons.thermostat,
  ),
];

const categories = ['cedera','pernapasan','gejala-umum'];

class HomePage extends StatelessWidget {
  final void Function(ThemeMode) onChangeTheme;
  const HomePage({super.key, required this.onChangeTheme});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('PediCare'),
        actions: [
          PopupMenuButton<String>(
            onSelected: (v) {
              if (v=='settings') Navigator.pushNamed(context, '/settings');
              if (v=='alat') Navigator.pushNamed(context, '/alat');
            },
            itemBuilder: (ctx)=>[
              const PopupMenuItem(value:'settings', child: Text('Setting')),
              const PopupMenuItem(value:'alat', child: Text('Alat P3K')),
            ],
          )
        ],
      ),
      body: ListView(
        children: [
          Image.asset('assets/images/banner.png', fit: BoxFit.cover, height: 180),
          const SizedBox(height: 12),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16.0),
            child: Wrap(
              spacing: 12, runSpacing: 12,
              children: [
                _MenuButton(icon: Icons.category, label: 'Kategori', onTap: ()=>Navigator.pushNamed(context,'/categories')),
                _MenuButton(icon: Icons.medical_services, label: 'Alat P3K', onTap: ()=>Navigator.pushNamed(context,'/alat')),
                _MenuButton(icon: Icons.ondemand_video, label: 'Video Edukasi', onTap: ()=>Navigator.pushNamed(context,'/videos')),
                _MenuButton(icon: Icons.settings, label: 'Setting', onTap: ()=>Navigator.pushNamed(context,'/settings')),
              ],
            ),
          ),
          const SizedBox(height: 16),
          const Padding(
            padding: EdgeInsets.symmetric(horizontal: 16.0),
            child: Text('Topik Populer', style: TextStyle(fontWeight: FontWeight.bold)),
          ),
          ...topics.take(4).map((t)=>_TopicTile(topic: t)).toList(),
          const SizedBox(height: 16),
        ],
      ),
    );
  }
}

class _MenuButton extends StatelessWidget {
  final IconData icon;
  final String label;
  final VoidCallback onTap;
  const _MenuButton({required this.icon, required this.label, required this.onTap, super.key});
  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(16),
      child: Ink(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(16),
          color: Theme.of(context).colorScheme.secondaryContainer,
        ),
        child: SizedBox(width: 160, height: 90,
          child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
            Icon(icon, size: 28),
            const SizedBox(height: 8),
            Text(label, style: const TextStyle(fontWeight: FontWeight.w600)),
          ]),
        ),
      ),
    );
  }
}

class _TopicTile extends StatelessWidget {
  final Topic topic;
  const _TopicTile({required this.topic, super.key});
  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: Icon(topic.icon, color: Theme.of(context).colorScheme.primary),
      title: Text(topic.title),
      subtitle: Text(topic.summary),
      trailing: const Icon(Icons.chevron_right),
      onTap: ()=>Navigator.pushNamed(context, '/detail', arguments: topic),
    );
  }
}

class CategoriesPage extends StatefulWidget {
  const CategoriesPage({super.key});
  @override
  State<CategoriesPage> createState() => _CategoriesPageState();
}

class _CategoriesPageState extends State<CategoriesPage> {
  String selected = 'semua';
  String query = '';

  @override
  Widget build(BuildContext context) {
    final cats = ['semua', ...categories];
    final filtered = topics.where((t) {
      final okCat = selected == 'semua' || t.category == selected;
      final text = (t.title + t.summary + t.symptoms.join(' ') + t.steps.join(' ')).toLowerCase();
      final okQuery = query.isEmpty || text.contains(query.toLowerCase());
      return okCat && okQuery;
    }).toList();

    return Scaffold(
      appBar: AppBar(title: const Text('Kategori')),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(12.0),
            child: Row(children: [
              Expanded(child: TextField(
                decoration: const InputDecoration(hintText: 'Cari topik...', prefixIcon: Icon(Icons.search), border: OutlineInputBorder()),
                onChanged: (v)=>setState(()=>query=v),
              )),
              const SizedBox(width: 8),
              DropdownButton<String>(
                value: selected,
                items: cats.map((c)=>DropdownMenuItem(value:c, child: Text(c))).toList(),
                onChanged: (v)=>setState(()=>selected=v??'semua'),
              )
            ]),
          ),
          Expanded(child: ListView.builder(
            itemCount: filtered.length,
            itemBuilder: (_, i)=>_TopicTile(topic: filtered[i]),
          )),
        ],
      ),
    );
  }
}

class CategoryListPage extends StatelessWidget {
  final String category;
  const CategoryListPage({super.key, required this.category});
  @override
  Widget build(BuildContext context) {
    final list = topics.where((t)=>t.category==category).toList();
    return Scaffold(
      appBar: AppBar(title: Text('Kategori: $category')),
      body: ListView.builder(itemCount: list.length, itemBuilder: (_,i)=>_TopicTile(topic: list[i])),
    );
  }
}

class DetailPage extends StatelessWidget {
  final Topic topic;
  const DetailPage({super.key, required this.topic});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(topic.title)),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Image.asset('assets/images/banner.png', height: 140, fit: BoxFit.cover),
          const SizedBox(height: 12),
          Text(topic.summary, style: const TextStyle(color: Colors.black54)),
          const SizedBox(height: 12),
          const Text('Gejala', style: TextStyle(fontWeight: FontWeight.bold)),
          const SizedBox(height: 6),
          ...topic.symptoms.map((s)=>ListTile(leading: const Icon(Icons.circle, size: 8), title: Text(s))),
          const SizedBox(height: 6),
          const Text('Langkah Pertolongan', style: TextStyle(fontWeight: FontWeight.bold)),
          const SizedBox(height: 6),
          ...topic.steps.asMap().entries.map((e)=>ListTile(
            leading: CircleAvatar(radius: 12, child: Text('${e.key+1}')),
            title: Text(e.value),
          )),
          const SizedBox(height: 12),
          FilledButton.icon(
            onPressed: ()=>_launch('https://www.youtube.com/results?search_query=pertolongan+pertama+anak+' + Uri.encodeComponent(topic.title)),
            icon: const Icon(Icons.ondemand_video),
            label: const Text('Cari Video YouTube Terkait'),
          ),
          const SizedBox(height: 6),
          const Text('Disclaimer: Edukasi, bukan pengganti nasihat medis. Darurat: 112/119.', style: TextStyle(fontSize: 12, color: Colors.black54)),
        ],
      ),
    );
  }
}

class VideoPage extends StatelessWidget {
  const VideoPage({super.key});
  @override
  Widget build(BuildContext context) {
    final links = [
      ('CPR Anak Ringkas','https://www.youtube.com/results?search_query=CPR+anak+ringkas'),
      ('Cara Mengatasi Tersedak Anak','https://www.youtube.com/results?search_query=tersedak+anak+pertolongan+pertama'),
      ('Menghentikan Mimisan','https://www.youtube.com/results?search_query=mimisan+anak+cara+menghentikan'),
      ('Keseleo: Metode RICE','https://www.youtube.com/results?search_query=keseleo+RICE+anak'),
    ];
    return Scaffold(
      appBar: AppBar(title: const Text('Video Edukasi')),
      body: ListView.separated(
        padding: const EdgeInsets.all(12),
        itemCount: links.length,
        separatorBuilder: (_, __)=>const Divider(),
        itemBuilder: (_, i){
          final (title, url) = links[i];
          return ListTile(
            leading: const Icon(Icons.play_circle),
            title: Text(title),
            subtitle: Text(url),
            onTap: ()=>_launch(url),
          );
        },
      ),
    );
  }
}

class AlatP3KPage extends StatelessWidget {
  const AlatP3KPage({super.key});
  @override
  Widget build(BuildContext context) {
    final items = [
      'Kasa steril & perban elastis',
      'Plester berbagai ukuran',
      'Gel/krim pendingin luka bakar',
      'Larutan NaCl 0,9% (saline)',
      'Obat antiseptik (povidon iodine)',
      'Sarung tangan sekali pakai',
      'Gunting & pinset',
      'Termometer digital',
      'Kantong es instan / kompres dingin',
      'Masker sekali pakai',
    ];
    return Scaffold(
      appBar: AppBar(title: const Text('Alat P3K')),
      body: ListView.builder(
        padding: const EdgeInsets.all(12),
        itemCount: items.length,
        itemBuilder: (_, i)=>Card(
          child: ListTile(
            leading: const Icon(Icons.medical_services_outlined),
            title: Text(items[i]),
          ),
        ),
      ),
    );
  }
}

class SettingsPage extends StatefulWidget {
  final void Function(ThemeMode) onChangeTheme;
  const SettingsPage({super.key, required this.onChangeTheme});
  @override
  State<SettingsPage> createState() => _SettingsPageState();
}

class _SettingsPageState extends State<SettingsPage> {
  bool dark = false;
  final ctrlEmail = TextEditingController();

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    final sp = await SharedPreferences.getInstance();
    setState(() {
      dark = sp.getBool('dark') ?? false;
      ctrlEmail.text = sp.getString('email') ?? '';
    });
  }

  Future<void> _save() async {
    final sp = await SharedPreferences.getInstance();
    await sp.setBool('dark', dark);
    await sp.setString('email', ctrlEmail.text);
    widget.onChangeTheme(dark ? ThemeMode.dark : ThemeMode.light);
    if (mounted) ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Pengaturan disimpan')));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Setting')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          SwitchListTile(
            value: dark,
            onChanged: (v)=>setState(()=>dark=v),
            title: const Text('Mode Gelap'),
          ),
          const SizedBox(height: 8),
          const Text('Email (opsional untuk profil)', style: TextStyle(fontWeight: FontWeight.bold)),
          const SizedBox(height: 6),
          TextField(
            controller: ctrlEmail,
            decoration: const InputDecoration(border: OutlineInputBorder(), hintText: 'nama@email.com'),
          ),
          const SizedBox(height: 12),
          FilledButton.icon(onPressed: _save, icon: const Icon(Icons.save), label: const Text('Simpan')),
        ],
      ),
    );
  }
}

Future<void> _launch(String url) async {
  final uri = Uri.parse(url);
  if (!await launchUrl(uri, mode: LaunchMode.externalApplication)) {
    throw Exception('Could not launch $url');
  }
}
