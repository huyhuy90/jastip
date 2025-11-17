import 'package:flutter/material.dart';

class OrdersScreen extends StatefulWidget {
  const OrdersScreen({super.key});

  @override
  State<OrdersScreen> createState() => _OrdersScreenState();
}

class _OrdersScreenState extends State<OrdersScreen>
    with SingleTickerProviderStateMixin {
  late TabController tabController;

  @override
  void initState() {
    super.initState();
    tabController = TabController(length: 3, vsync: this);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,

      appBar: AppBar(
        elevation: 0,
        backgroundColor: Colors.white,
        title: const Text(
          "Pesanan Saya",
          style: TextStyle(fontWeight: FontWeight.bold),
        ),

        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(55),
          child: Container(
            alignment: Alignment.centerLeft,
            margin: const EdgeInsets.symmetric(horizontal: 18, vertical: 10),
            child: TabBar(
              controller: tabController,

              indicator: BoxDecoration(
                color: const Color(0xff2D8CFF),
                borderRadius: BorderRadius.circular(10),
              ),

              labelColor: Colors.white,
              unselectedLabelColor: Colors.black87,

              labelStyle:
                  const TextStyle(fontWeight: FontWeight.w600, fontSize: 14),
              unselectedLabelStyle:
                  const TextStyle(fontWeight: FontWeight.w500, fontSize: 14),

              tabs: [
                _tabBox("Semua"),
                _tabBox("Diproses"),
                _tabBox("Selesai"),
              ],
            ),
          ),
        ),
      ),

      body: TabBarView(
        controller: tabController,
        children: [
          _orderList(), // 👈 list item ditaruh disini
          const Center(child: Text("Diproses")),
          const Center(child: Text("Selesai")),
        ],
      ),
    );
  }

  /// 🔹 Order List Layout
  Widget _orderList() {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        _orderItem(
          image: "https://i.pinimg.com/736x/37/34/97/373497b713560f9ee409effb26ec42e3.jpg",
          title: "Nasi Goreng Special",
          price: "Rp 25.000",
          status: "Sedang Diproses",
        ),
        const SizedBox(height: 12),
        _orderItem(
          image: "https://www.jagel.id/api/listimage/v/Nasi-Ayam-Geprek-Level-3-0-7125f018fd3700da.jpg",
          title: "Ayam Geprek Level 3",
          price: "Rp 28.000",
          status: "Selesai",
        ),
      ],
    );
  }

  /// 🔹 Single Order Card Layout
  Widget _orderItem({
    required String image,
    required String title,
    required String price,
    required String status,
  }) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 8,
            offset: const Offset(0, 4),
          )
        ],
      ),

      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Row atas
          Row(
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(12),
                child: Image.network(image, height: 60, width: 60, fit: BoxFit.cover),
              ),
              const SizedBox(width: 14),

              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(title,
                        style: const TextStyle(
                            fontWeight: FontWeight.bold, fontSize: 16)),
                    const SizedBox(height: 4),
                    Text(price,
                        style: const TextStyle(
                            fontSize: 14, fontWeight: FontWeight.w500)),
                  ],
                ),
              ),
            ],
          ),

          const SizedBox(height: 10),

          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                status,
                style: TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.bold,
                  color: status == "Selesai"
                      ? Colors.green
                      : status == "Sedang Diproses"
                          ? Colors.orange
                          : Colors.grey,
                ),
              ),

              TextButton(
                style: TextButton.styleFrom(
                  backgroundColor: const Color(0xff2D8CFF),
                  padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10)),
                ),
                onPressed: () {},
                child: const Text("Lihat Detail",
                    style: TextStyle(color: Colors.white)),
              ),
            ],
          )
        ],
      ),
    );
  }

  /// 🔹 Tab Chip Builder
  Widget _tabBox(String text) {
    return Container(
      alignment: Alignment.center,
      padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 10),
      child: Text(text),
    );
  }
}
