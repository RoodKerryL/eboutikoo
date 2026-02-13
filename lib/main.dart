import 'package:flutter/material.dart';
import 'dart:async';

void main() => runApp(const EBoutikooApp());

class EBoutikooApp extends StatelessWidget {
  const EBoutikooApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(primaryColor: const Color(0xFF5D78FF), appBarTheme: const AppBarTheme(backgroundColor: Color(0xFF5D78FF))),
      home: const SplashScreen(),
    );
  }
}

class Pwodwi {
  final String non, imaj, pri, kategori;
  Pwodwi(this.non, this.imaj, this.pri, this.kategori);
}

final List<Pwodwi> lisPwodwi = [
  Pwodwi("Savon Natirèl", "assets/images/savon_natirel.avif", "250 HTG", "Savon"),
  Pwodwi("Lwil Koko", "assets/images/lwil_kokoye.avif", "500 HTG", "Lwil"),
  Pwodwi("Krèm Vizaj", "assets/images/krem_po.avif", "750 HTG", "Bote"),
  Pwodwi("Lwil Zaboka", "assets/images/lwil_zaboka.avif", "600 HTG", "Lwil"),
  Pwodwi("Chanpou Natirèl", "assets/images/chanpou_natirel.avif", "450 HTG", "Bote"),
];
List<Pwodwi> lisPanye = [];

Widget bwatTeks(String t, TextEditingController? c, {bool obs = false}) {
  return Padding(
    padding: const EdgeInsets.only(bottom: 15),
    child: TextField(controller: c, obscureText: obs, decoration: InputDecoration(labelText: t, border: const OutlineInputBorder())),
  );
}

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});
  @override State<SplashScreen> createState() => _SplashScreenState();
}
class _SplashScreenState extends State<SplashScreen> {
  @override void initState() {
    super.initState();
    Timer(const Duration(seconds: 2), () => Navigator.pushReplacement(context, MaterialPageRoute(builder: (c) => const PajLogin())));
  }
  @override Widget build(BuildContext context) {
    return const Scaffold(backgroundColor: Color(0xFF5D78FF), 
    body: Center(child: Text("EBoutikoo", style: TextStyle(color: Colors.white, fontSize: 35, fontWeight: FontWeight.bold))));
  }
}

class PajLogin extends StatefulWidget {
  const PajLogin({super.key});
  @override State<PajLogin> createState() => _PajLoginState();
}
class _PajLoginState extends State<PajLogin> {
  final _e = TextEditingController(), _p = TextEditingController();
  @override Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.all(30),
        child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
          const Text("EBoutikoo", style: TextStyle(fontSize: 30, fontWeight: FontWeight.bold, color: Color(0xFF5D78FF))),
          const SizedBox(height: 30),
          bwatTeks("Imel", _e), bwatTeks("Modpas", _p, obs: true),
          SizedBox(width: double.infinity, child: ElevatedButton(onPressed: () => (_e.text.isNotEmpty && _p.text.isNotEmpty) ? 
          Navigator.pushReplacement(context, MaterialPageRoute(builder: (c) => const MainNavigation())) : null, 
          child: const Text("KONEKTE"))),
          TextButton(onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (c) => const PajSignUp())), 
          child: const Text("Kreye yon kont")),
        ]),
      ),
    );
  }
}

class PajSignUp extends StatelessWidget {
  const PajSignUp({super.key});
  @override Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Anrejistre")),
      body: Padding(padding: const EdgeInsets.all(25), 
      child: Column(children: [bwatTeks("Imel", null), bwatTeks("Modpas", null, obs: true), bwatTeks("Konfime Modpas", null, obs: true), 
      ElevatedButton(onPressed: () => Navigator.pop(context), 
      child: const Text("ENSKRI"))])),
    );
  }
}

class MainNavigation extends StatefulWidget {
  const MainNavigation({super.key});
  @override State<MainNavigation> createState() => _MainNavigationState();
}
class _MainNavigationState extends State<MainNavigation> {
  int _idx = 0;
  void aj(Pwodwi p) { setState(() => lisPanye.add(p)); ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("${p.non} ajoute!"))); }
  @override Widget build(BuildContext context) {
    final paj = [PajAkey(onAchte: aj), PajLisPwodwi(onAchte: aj), const PajPanye()];
    return Scaffold(
      appBar: AppBar(title: const Text("EBoutikoo")),
      drawer: Drawer(child: ListView(padding: EdgeInsets.zero, children: [
        const DrawerHeader(decoration: BoxDecoration(color: Color(0xFF5D78FF)), 
        child: Text("EBoutikoo", style: TextStyle(color: Colors.white, fontSize: 24))),
        ListTile(leading: const Icon(Icons.login), 
        title: const Text("Konekte"), onTap: () => Navigator.pushReplacement(context, MaterialPageRoute(builder: (c) => const PajLogin()))),
        ListTile(leading: const Icon(Icons.list), 
        title: const Text("Lis pwodwi"), onTap: () { Navigator.pop(context); setState(() => _idx = 1); }),
        ListTile(leading: const Icon(Icons.logout), 
        title: const Text("Dekonekte"), onTap: () => Navigator.pushReplacement(context, MaterialPageRoute(builder: (c) => const PajLogin()))),
      ])),
      body: paj[_idx],
      bottomNavigationBar: BottomNavigationBar(currentIndex: _idx, onTap: (i) => setState(() => _idx = i), 
      items: const [BottomNavigationBarItem(icon: Icon(Icons.home), label: "Akey"), 
      BottomNavigationBarItem(icon: Icon(Icons.list), label: "Pwodwi"), 
      BottomNavigationBarItem(icon: Icon(Icons.shopping_cart), label: "Panye")]),
    );
  }
}

class PajAkey extends StatelessWidget {
  final Function(Pwodwi) onAchte;
  const PajAkey({super.key, required this.onAchte});
  @override Widget build(BuildContext context) {
    return SingleChildScrollView(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      const Padding(padding: EdgeInsets.all(15), child: Text("Kategori", style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold))),
      ...["Savon", "Lwil", "Bote"].map((t) => _buildKat(context, t, const Color(0xFF5D78FF))),
      const Padding(padding: EdgeInsets.all(15), 
      child: Text("Rekòmande", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold))),
      _PwodwiCard(p: lisPwodwi[0], onAchte: onAchte), _PwodwiCard(p: lisPwodwi[1], onAchte: onAchte),
    ]));
  }
  Widget _buildKat(BuildContext ctx, String t, Color c) => InkWell(
    onTap: () => Navigator.push(ctx, MaterialPageRoute(builder: (c) => PajKategori(kat: t, onAchte: onAchte))), 
    child: Container(width: double.infinity, height: 55, 
    margin: const EdgeInsets.symmetric(horizontal: 15, vertical: 5), 
    decoration: BoxDecoration(color: c, borderRadius: BorderRadius.circular(10)), 
    child: Center(child: Text(t, style: const TextStyle(color: Colors.white, 
    fontWeight: FontWeight.bold, fontSize: 16)))));
}

class PajPanye extends StatefulWidget {
  const PajPanye({super.key});
  @override State<PajPanye> createState() => _PajPanyeState();
}
class _PajPanyeState extends State<PajPanye> {
  @override Widget build(BuildContext context) {
    return lisPanye.isEmpty ? const Center(
      child: Text("Panye a vid")) : ListView.builder(itemCount: lisPanye.length, itemBuilder: (c, i) => 
      ListTile(leading: Image.asset(lisPanye[i].imaj, width: 50), 
      title: Text(lisPanye[i].non), trailing: IconButton(icon: const Icon(Icons.delete, color: Colors.red), 
      onPressed: () => setState(() => lisPanye.removeAt(i)))));
  }
}

class _PwodwiCard extends StatelessWidget {
  final Pwodwi p; final Function(Pwodwi) onAchte;
  const _PwodwiCard({required this.p, required this.onAchte});
  @override Widget build(BuildContext context) {
    return Card(margin: const EdgeInsets.all(10), 
    child: Column(children: [Image.asset(p.imaj, height: 140, width: double.infinity, fit: BoxFit.cover), 
    ListTile(title: Text(p.non), subtitle: 
    Text(p.pri, style: const TextStyle(color: Colors.green)), 
    trailing: ElevatedButton(onPressed: () => onAchte(p), child: const Text("Achte")))]));
  }
}

class PajKategori extends StatelessWidget {
  final String kat; final Function(Pwodwi) onAchte;
  const PajKategori({super.key, required this.kat, required this.onAchte});
  @override Widget build(BuildContext context) {
    final lis = lisPwodwi.where((p) => p.kategori == kat).toList();
    return Scaffold(appBar: AppBar(title: Text(kat)), 
    body: ListView.builder(itemCount: lis.length, itemBuilder: (c, i) => _PwodwiCard(p: lis[i], onAchte: onAchte)));
  }
}

class PajLisPwodwi extends StatelessWidget {
  final Function(Pwodwi) onAchte;
  const PajLisPwodwi({super.key, required this.onAchte});
  @override Widget build(BuildContext context) {
    return ListView.builder(itemCount: lisPwodwi.length, itemBuilder: (c, i) => _PwodwiCard(p: lisPwodwi[i], onAchte: onAchte));
  }
}