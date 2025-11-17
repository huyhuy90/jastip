import 'package:flutter/material.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> fade;

  @override
  void initState() {
    _controller = AnimationController(
        vsync: this, duration: const Duration(milliseconds: 500))
      ..forward();

    fade = CurvedAnimation(parent: _controller, curve: Curves.easeOut);

    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xffF3F6FF),
      body: SafeArea(
        child: FadeTransition(
          opacity: fade,
          child: SingleChildScrollView(
            padding: const EdgeInsets.only(bottom: 50),
            child: Column(
              children: [
                const SizedBox(height: 20),

                /// HEADER
                AnimatedContainer(
                  duration: const Duration(milliseconds: 300),
                  padding: const EdgeInsets.all(20),
                  child: Column(
                    children: [
                      /// Avatar Glow
                      Container(
                        decoration: BoxDecoration(boxShadow: [
                          BoxShadow(
                              color: Colors.blue.withOpacity(0.3),
                              blurRadius: 20,
                              spreadRadius: 5)
                        ]),
                        child: const CircleAvatar(
                          radius: 55,
                          backgroundColor: Colors.blue,
                          child:
                              Icon(Icons.person, size: 60, color: Colors.white),
                        ),
                      ),

                      const SizedBox(height: 15),
                      const Text("Fida",
                          style: TextStyle(
                              fontSize: 26, fontWeight: FontWeight.bold)),
                      Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 12, vertical: 4),
                        decoration: BoxDecoration(
                          color: Colors.blue.shade50,
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: const Text("0812xxxxx",
                            style: TextStyle(color: Colors.blue)),
                      )
                    ],
                  ),
                ),

                const SizedBox(height: 20),

                /// MENU SECTION
                sectionTitle("Akun Saya"),
                menuCard([
                  menuItem(Icons.edit, "Edit Profil", () {}),
                  menuItem(Icons.location_on, "Alamat Pengiriman", () {}),
                  menuItem(Icons.credit_card, "Metode Pembayaran", () {}),
                  menuItem(Icons.favorite, "Wishlist", () {}),
                ]),

                sectionTitle("Pengaturan"),
                menuCard([
                  menuItem(Icons.notifications, "Notifikasi", () {}),
                  menuItem(Icons.security, "Keamanan", () {}),
                  menuItem(Icons.help_outline, "Pusat Bantuan", () {}),
                ]),

                const SizedBox(height: 20),

                logoutButton(),
              ],
            ),
          ),
        ),
      ),
    );
  }

  /// --- UI COMPONENTS ---

  Widget sectionTitle(String title) => Container(
        width: double.infinity,
        margin: const EdgeInsets.only(left: 18, bottom: 6, top: 20),
        child: Text(
          title,
          style:
              TextStyle(fontSize: 15, fontWeight: FontWeight.bold, color: Colors.grey.shade700),
        ),
      );

  Widget menuCard(List<Widget> children) {
    return Container(
      width: double.infinity,
      margin: const EdgeInsets.symmetric(horizontal: 15),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 12,
            offset: const Offset(0, 3),
          )
        ],
      ),
      child: Column(children: children),
    );
  }

  Widget menuItem(IconData icon, String text, VoidCallback action) {
    return InkWell(
      onTap: action,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 14),
        child: Row(
          children: [
            Icon(icon, color: Colors.blue),
            const SizedBox(width: 15),
            Expanded(
                child: Text(text,
                    style: const TextStyle(fontSize: 16))),
            const Icon(Icons.chevron_right, color: Colors.grey)
          ],
        ),
      ),
    );
  }

  Widget logoutButton() {
    return InkWell(
      onTap: () => showDialog(
        context: context,
        builder: (_) => AlertDialog(
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
          title: const Text("Keluar Akun?"),
          content: const Text("Apakah kamu yakin ingin keluar?"),
          actions: [
            TextButton(onPressed: () => Navigator.pop(context), child: const Text("Batal")),
            ElevatedButton(
              style: ElevatedButton.styleFrom(backgroundColor: Colors.red),
              onPressed: () {},
              child: const Text("Keluar"),
            )
          ],
        ),
      ),
      child: Container(
        margin: const EdgeInsets.symmetric(horizontal: 20, vertical: 15),
        padding: const EdgeInsets.symmetric(vertical: 14),
        decoration: BoxDecoration(
          color: Colors.red.shade600,
          borderRadius: BorderRadius.circular(16),
        ),
        child: const Center(
          child: Text("Keluar",
              style: TextStyle(
                  color: Colors.white,
                  fontSize: 16,
                  fontWeight: FontWeight.bold)),
        ),
      ),
    );
  }
}
