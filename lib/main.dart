import 'package:flutter/material.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';

void main() => runApp(const MaterialApp(home: SplashScreen(), debugShowCheckedModeBanner: false));

const storage = FlutterSecureStorage();

//////////////////////////////////////////////////
// 1. SPLASH SCREEN (LOGO)
//////////////////////////////////////////////////
class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});
  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    Future.delayed(const Duration(seconds: 3), () {
      Navigator.pushReplacement(context, MaterialPageRoute(builder: (c) => const LoginPage()));
    });
  }

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      backgroundColor: Colors.white,
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.devices, size: 120, color: Colors.blueAccent),
            SizedBox(height: 20),
            Text("TECH-BOUTIKOO", style: TextStyle(fontSize: 30, fontWeight: FontWeight.bold, color: Colors.blueAccent)),
            CircularProgressIndicator(),
          ],
        ),
      ),
    );
  }
}

//////////////////////////////////////////////////
// 2. PAJ KONEKSYON (LOGIN)
//////////////////////////////////////////////////
class LoginPage extends StatefulWidget {
  const LoginPage({super.key});
  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passController = TextEditingController();

  void _konekte() {
    if (_emailController.text == "admin@boutik.com" && _passController.text == "1234") {
      Navigator.pushReplacement(context, MaterialPageRoute(builder: (c) => const MainNavigation()));
    } else {
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text("Email oswa Modpas pa bon!")));
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.all(30),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text("Konekte", style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold)),
            const SizedBox(height: 30),
            TextField(controller: _emailController, decoration: const InputDecoration(labelText: "Email", border: OutlineInputBorder())),
            const SizedBox(height: 15),
            TextField(controller: _passController, obscureText: true, decoration: const InputDecoration(labelText: "Modpas", border: OutlineInputBorder())),
            const SizedBox(height: 20),
            SizedBox(width: double.infinity, child: ElevatedButton(onPressed: _konekte, child: const Text("KONEKTE"))),
            const SizedBox(height: 40),
            Container(padding: const EdgeInsets.all(10), color: Colors.grey.shade200, child: const Text("ID: admin@boutik.com\nPASS: 1234", textAlign: TextAlign.center))
          ],
        ),
      ),
    );
  }
}

//////////////////////////////////////////////////
// 3. NAVIGASYON PRINCIPAL
//////////////////////////////////////////////////
class MainNavigation extends StatefulWidget {
  const MainNavigation({super.key});
  @override
  State<MainNavigation> createState() => _MainNavigationState();
}

class _MainNavigationState extends State<MainNavigation> {
  int _idx = 0;
  final List<Widget> _pages = [const HomePage(), const PanierPage()];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      drawer: Drawer(
        child: Column(
          children: [
            const UserAccountsDrawerHeader(
              decoration: BoxDecoration(color: Colors.blueAccent),
              accountName: Text("Admin Tech"),
              accountEmail: Text("admin@boutik.com"),
              currentAccountPicture: CircleAvatar(backgroundColor: Colors.white, child: Icon(Icons.person, color: Colors.blueAccent)),
            ),
            ListTile(leading: const Icon(Icons.home), title: const Text("Boutik"), onTap: () { Navigator.pop(context); setState(() => _idx = 0); }),
            ListTile(leading: const Icon(Icons.shopping_cart), title: const Text("Panier"), onTap: () { Navigator.pop(context); setState(() => _idx = 1); }),
            const Spacer(),
            ListTile(leading: const Icon(Icons.logout, color: Colors.red), title: const Text("Dekonekte"), onTap: () => Navigator.pushReplacement(context, MaterialPageRoute(builder: (c) => const LoginPage()))),
          ],
        ),
      ),
      body: _pages[_idx],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _idx,
        onTap: (i) => setState(() => _idx = i),
        items: const [BottomNavigationBarItem(icon: Icon(Icons.home), label: "Boutik"), BottomNavigationBarItem(icon: Icon(Icons.shopping_cart), label: "Panier")],
      ),
    );
  }
}

//////////////////////////////////////////////////
// 4. PAJ AKÈY (HOME)
//////////////////////////////////////////////////
class HomePage extends StatelessWidget {
  const HomePage({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Tech Boutik"), backgroundColor: Colors.blueAccent),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(15),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text("Kategori", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            const SizedBox(height: 10),
            const KategoriCard(tit: "Smartphones & Tablets", imaj: "https://images.unsplash.com/photo-1511707171634-5f897ff02aa9?w=400"),
            const KategoriCard(tit: "Laptops & Gaming", imaj: "https://images.unsplash.com/photo-1496181133206-80ce9b88a853?w=400"),
            const SizedBox(height: 20),
            const Text("Pwodwi Popilè", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            GridView.count(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              crossAxisCount: 2,
              crossAxisSpacing: 10,
              mainAxisSpacing: 10,
              childAspectRatio: 0.7,
              children: const [
                PwodwiCard(id: "1", non: "iPhone 15 Pro", pri: "999 USD", desc: "Dènye modèl iPhone ak chip A17.", imaj: "https://images.unsplash.com/photo-1696446701796-da61225697cc?w=300"),
                PwodwiCard(id: "2", non: "MacBook Air M2", pri: "1199 USD", desc: "Laptop ki pi lejè ak pwisan an.", imaj: "https://images.unsplash.com/photo-1611186871348-b1ce696e52c9?w=300"),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

//////////////////////////////////////////////////
// 5. PAJ KATEGORI (LÈW KLIKÉ SOU YON KATEGORI)
//////////////////////////////////////////////////
class CategoryProductsPage extends StatelessWidget {
  final String titi;
  const CategoryProductsPage({super.key, required this.titi});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(titi), backgroundColor: Colors.blueAccent),
      body: GridView.count(
        padding: const EdgeInsets.all(15),
        crossAxisCount: 2,
        crossAxisSpacing: 10,
        mainAxisSpacing: 10,
        childAspectRatio: 0.7,
        children: [
          // Egzanp Pwodwi pou kategori a
          PwodwiCard(id: "10", non: "$titi Pro Max", pri: "1500 USD", desc: "Pi bon nan kategori $titi.", imaj: "https://images.unsplash.com/photo-1519389950473-47ba0277781c?w=300"),
          PwodwiCard(id: "11", non: "$titi Lite", pri: "500 USD", desc: "Vèsyon ekonomik pou $titi.", imaj: "https://images.unsplash.com/photo-1498050108023-c5249f4df085?w=300"),
        ],
      ),
    );
  }
}

//////////////////////////////////////////////////
// WIDGETS YO
//////////////////////////////////////////////////
class KategoriCard extends StatelessWidget {
  final String tit, imaj;
  const KategoriCard({super.key, required this.tit, required this.imaj});
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => Navigator.push(context, MaterialPageRoute(builder: (c) => CategoryProductsPage(titi: tit))),
      child: Container(
        height: 100, margin: const EdgeInsets.only(bottom: 10),
        decoration: BoxDecoration(borderRadius: BorderRadius.circular(15), image: DecorationImage(image: NetworkImage(imaj), fit: BoxFit.cover, colorFilter: ColorFilter.mode(Colors.black.withOpacity(0.4), BlendMode.darken))),
        child: Center(child: Text(tit, style: const TextStyle(color: Colors.white, fontSize: 20, fontWeight: FontWeight.bold))),
      ),
    );
  }
}

class PwodwiCard extends StatelessWidget {
  final String id, non, pri, desc, imaj;
  const PwodwiCard({super.key, required this.id, required this.non, required this.pri, required this.desc, required this.imaj});
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => Navigator.push(context, MaterialPageRoute(builder: (c) => ProductDetails(non: non, pri: pri, desc: desc, imaj: imaj))),
      child: Card(
        child: Column(
          children: [
            Expanded(child: Image.network(imaj, fit: BoxFit.cover, width: double.infinity)),
            Text(non, style: const TextStyle(fontWeight: FontWeight.bold)),
            Text(pri),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                IconButton(icon: const Icon(Icons.favorite_border, color: Colors.red), onPressed: () {}),
                IconButton(icon: const Icon(Icons.add_shopping_cart, color: Colors.blue), onPressed: () async {
                  await storage.write(key: "prod_$id", value: "$non - $pri");
                  ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("$non ajoute!")));
                }),
              ],
            )
          ],
        ),
      ),
    );
  }
}

class ProductDetails extends StatelessWidget {
  final String non, pri, desc, imaj;
  const ProductDetails({super.key, required this.non, required this.pri, required this.desc, required this.imaj});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(non)),
      body: Column(children: [
        Image.network(imaj, height: 300, width: double.infinity, fit: BoxFit.cover),
        Padding(padding: const EdgeInsets.all(20), child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text(non, style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
          Text(pri, style: const TextStyle(fontSize: 20, color: Colors.blue)),
          const SizedBox(height: 20),
          Text(desc, style: const TextStyle(fontSize: 16)),
          const SizedBox(height: 30),
          ElevatedButton(onPressed: () => Navigator.pop(context), child: const Text("Tounen nan Boutik")),
        ]))
      ]),
    );
  }
}

class PanierPage extends StatefulWidget {
  const PanierPage({super.key});
  @override
  State<PanierPage> createState() => _PanierPageState();
}

class _PanierPageState extends State<PanierPage> {
  List<String> lis = [];
  @override
  void initState() { super.initState(); _chaje(); }
  void _chaje() async {
    Map<String, String> tout = await storage.readAll();
    setState(() => lis = tout.entries.where((e) => e.key.startsWith("prod_")).map((e) => e.value).toList());
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Panier")),
      body: lis.isEmpty ? const Center(child: Text("Panier vid")) : ListView.builder(itemCount: lis.length, itemBuilder: (c, i) => ListTile(leading: const Icon(Icons.laptop), title: Text(lis[i]))),
      floatingActionButton: FloatingActionButton(onPressed: () async { await storage.deleteAll(); _chaje(); }, child: const Icon(Icons.delete)),
    );
  }
}//////////////////////////////////////////////////
// 3. NAVIGASYON PRINCIPAL (AK DRAWER)
//////////////////////////////////////////////////
class MainNavigation extends StatefulWidget {
  const MainNavigation({super.key});
  @override
  State<MainNavigation> createState() => _MainNavigationState();
}

class _MainNavigationState extends State<MainNavigation> {
  int _idx = 0;
  
  // Lis paj yo
  final List<Widget> _pages = [const HomePage(), const PanierPage()];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // KREYE MENU LATERAL LA ISIT LA
      drawer: Drawer(
        child: Column(
          children: [
            // Tèt menu a ak enfòmasyon admin nan
            const UserAccountsDrawerHeader(
              decoration: BoxDecoration(color: Colors.blueAccent),
              accountName: Text("Admin Tech", style: TextStyle(fontWeight: FontWeight.bold)),
              accountEmail: Text("admin@boutik.com"),
              currentAccountPicture: CircleAvatar(
                backgroundColor: Colors.white, 
                child: Icon(Icons.person, size: 45, color: Colors.blueAccent)
              ),
            ),
            // Opsyon: Boutik
            ListTile(
              leading: const Icon(Icons.storefront, color: Colors.blueAccent),
              title: const Text("Boutik"),
              onTap: () {
                setState(() => _idx = 0);
                Navigator.pop(context); // Fèmen menu a apre klike
              },
            ),
            // Opsyon: Panier
            ListTile(
              leading: const Icon(Icons.shopping_cart_outlined, color: Colors.blueAccent),
              title: const Text("Panier"),
              onTap: () {
                setState(() => _idx = 1);
                Navigator.pop(context); // Fèmen menu a apre klike
              },
            ),
            const Divider(), // Yon ti liy separasyon
            const Spacer(), // Pouse rès atik yo anba nèt
            // Opsyon: Dekonekte
            ListTile(
              leading: const Icon(Icons.logout, color: Colors.red),
              title: const Text("Dekonekte", style: TextStyle(color: Colors.red)),
              onTap: () {
                Navigator.pushReplacement(
                  context, 
                  MaterialPageRoute(builder: (c) => const LoginPage())
                );
              },
            ),
            const SizedBox(height: 20),
          ],
        ),
      ),
      // Kontni paj la chanje selon index _idx
      body: _pages[_idx],
      // Bottom Bar la toujou la pou aksè rapid
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _idx,
        onTap: (i) => setState(() => _idx = i),
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: "Boutik"),
          BottomNavigationBarItem(icon: Icon(Icons.shopping_cart), label: "Panier")
        ],
      ),
    );
  }
}