import 'package:flutter/material.dart';
// <-- Import pour quitter l'app
// ignore: depend_on_referenced_packages
import 'package:google_fonts/google_fonts.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color.fromARGB(255, 51, 163, 237),
        title: Text(
          'Page d\'aide',
          style: GoogleFonts.roboto(
            color: const Color.fromARGB(255, 255, 255, 255),
            fontSize: 20,
          ),
        ),
        centerTitle: true,
        iconTheme:
            const IconThemeData(color: Color.fromARGB(255, 255, 255, 255)),
        actions: [
          IconButton(
            icon: const Icon(Icons.search),
            tooltip: 'Rechercher',
            onPressed: () {
              // Handle search button press
            },
          ),
        ],
      ),
      drawer: Drawer(
        child: ListView(
          padding: EdgeInsets.zero,
          children: const [
            DrawerHeader(
              decoration:
                  BoxDecoration(color: Color.fromARGB(255, 51, 163, 237)),
              child: Text(
                'Menu',
                style: TextStyle(color: Colors.white, fontSize: 24),
              ),
            ),
            ListTile(
              leading:
                  Icon(Icons.home, color: Color.fromARGB(255, 14, 50, 230)),
              title: Text(
                'Accueil',
                style: TextStyle(
                    color: Color.fromARGB(255, 14, 50, 230), fontSize: 20),
              ),
            ),
            Spacer(),

            // ---- Bouton Quitter en bas ----
            ListTile(
              leading:
                  Icon(Icons.outbox, color: Color.fromARGB(255, 230, 14, 14)),
              title: Text(
                'Quitter',
                style: TextStyle(color: Color(0xFFE60E0E), fontSize: 20),
              ),
            ),
          ],
        ),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            ElevatedButton(
              onPressed: () => Navigator.pushNamed(context, '/profile'),
              child: const Text("Aller au Profil"),
            ),
            ElevatedButton(
              onPressed: () => Navigator.pushNamed(context, '/settings'),
              child: const Text("Aller aux Paramètres"),
            ),
            ElevatedButton(
              onPressed: () => Navigator.pushNamed(context, '/help'),
              child: const Text("Aller à l'Aide"),
            ),
          ],
        ),
      ),
    );
  }
}
