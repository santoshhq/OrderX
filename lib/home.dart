import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:orderx/livecoincard.dart';
import 'dart:ui';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int _currentIndex = 0;
  int _selectedTab = 0;

  final String userName = "Santosh";
  double balance = 188575.41;

  final List<Map<String, dynamic>> orders = [
    {
      'coin': 'BTC',
      'type': 'Buy',
      'entry': 98453,
      'sl': 97453,
      'tp': 99453,
      'status': 'Pending',
    },
    {
      'coin': 'SOL',
      'type': 'Sell',
      'entry': 98453,
      'sl': 97453,
      'tp': 99453,
      'pl': '+1.5',
      'status': 'Active',
    },
  ];

  Color _statusColor(String status) {
    switch (status) {
      case 'Active':
        return Colors.greenAccent;
      case 'Pending':
        return Colors.orangeAccent;
      case 'Cancelled':
        return Colors.redAccent;
      default:
        return Colors.white70;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // 🔹 Greeting
                Row(
                  children: [
                    const CircleAvatar(
                      radius: 22,
                      backgroundColor: Colors.white24,
                      child: Icon(Icons.person, color: Colors.white, size: 24),
                    ),
                    const SizedBox(width: 12),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          "Hello,",
                          style: GoogleFonts.poppins(
                            fontSize: 14,
                            fontWeight: FontWeight.w400,
                            color: Colors.white70,
                          ),
                        ),
                        Text(
                          userName,
                          style: GoogleFonts.poppins(
                            fontSize: 15,
                            fontWeight: FontWeight.w700,
                            color: Colors.white,
                          ),
                        ),
                      ],
                    ),
                    const Spacer(),
                    IconButton(
                      icon: const Icon(
                        Icons.notifications_outlined,
                        color: Colors.white,
                        size: 26,
                      ),
                      onPressed: () {
                        // TODO: handle notifications
                      },
                    ),
                  ],
                ),

                const SizedBox(height: 24), // 👌 gap between families
                // 🔹 Family 2: Investments
                Text(
                  "Your Account",
                  style: GoogleFonts.poppins(
                    fontSize: 16,
                    //fontWeight: FontWeight.w800,
                    color: Colors.white,
                  ),
                ),
                const SizedBox(height: 12),

                Container(
                  padding: const EdgeInsets.all(18),
                  decoration: BoxDecoration(
                    color: const Color(0xFF1E1B29), // dark background
                    borderRadius: BorderRadius.circular(16),
                    border: Border.all(color: Colors.white54, width: 1),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      /// 🔹 Top Row: Wallet Icon + Title + Menu
                      Row(
                        children: [
                          Container(
                            padding: const EdgeInsets.all(6),
                            decoration: BoxDecoration(
                              color: Colors.deepPurpleAccent,
                              borderRadius: BorderRadius.circular(10),
                            ),
                            child: const Icon(
                              Icons.account_balance_wallet,
                              color: Colors.white,
                              size: 20,
                            ),
                          ),
                          const SizedBox(width: 10),
                          Text(
                            "Available Balance",
                            style: GoogleFonts.poppins(
                              fontSize: 15,
                              fontWeight: FontWeight.w600,
                              color: Colors.white,
                            ),
                          ),
                          const Spacer(),
                          const Icon(
                            Icons.more_horiz,
                            color: Colors.white70,
                            size: 22,
                          ),
                        ],
                      ),

                      const SizedBox(height: 18),

                      /// 🔹 Balance
                      Row(
                        children: [
                          Text(
                            "\$${balance.toStringAsFixed(2)}",
                            style: GoogleFonts.poppins(
                              fontSize: 23,
                              fontWeight: FontWeight.w700,
                              color: Colors.deepPurpleAccent,
                            ),
                          ),
                          const Spacer(),
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 6,
                              vertical: 2,
                            ),
                            decoration: BoxDecoration(
                              color: Colors.deepPurpleAccent.withOpacity(0.15),
                              borderRadius: BorderRadius.circular(6),
                            ),
                            child: Row(
                              children: [
                                const Icon(
                                  Icons.arrow_upward,
                                  size: 14,
                                  color: Colors.deepPurpleAccent,
                                ),
                                const SizedBox(width: 3),
                                Text(
                                  "232.5%",
                                  style: GoogleFonts.poppins(
                                    fontSize: 13,
                                    fontWeight: FontWeight.w600,
                                    color: Colors.deepPurpleAccent,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),

                      const SizedBox(height: 6),

                      /// 🔹 Subtext Row (Available Balance + % Chip + Last 7 day)
                      Row(
                        children: [
                          Text(
                            "Available Balance",
                            style: GoogleFonts.poppins(
                              fontSize: 13,
                              color: Colors.white54,
                            ),
                          ),
                          const Spacer(),

                          const SizedBox(width: 10),
                          Text(
                            "Last 7 day",
                            style: GoogleFonts.poppins(
                              fontSize: 13,
                              color: Colors.white54,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 24),

                // 🔹 Tabs
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: [
                    _tabItem("Orders", 0),
                    _tabItem("Top 10 Chart", 1),
                    _tabItem("Watchlist", 2),
                    _tabItem("All", 3),
                  ],
                ),

                const SizedBox(height: 20),

                // 🔹 Content (Horizontal cards or orders)
                if (_selectedTab == 0)
                  _buildOrders()
                else if (_selectedTab == 1)
                  _buildTop10()
                else
                  Center(
                    child: Text(
                      "Coming Soon...",
                      style: GoogleFonts.poppins(
                        color: Colors.white70,
                        fontSize: 16,
                      ),
                    ),
                  ),
              ],
            ),
          ),
        ),
      ),

      // 🔹 Bottom Nav
      bottomNavigationBar: BottomNavigationBar(
        backgroundColor: Colors.black,
        currentIndex: _currentIndex,
        selectedItemColor: Colors.deepPurpleAccent,
        unselectedItemColor: Colors.white54,
        onTap: (index) => setState(() => _currentIndex = index),
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: "Dashboard"),
          BottomNavigationBarItem(
            icon: Icon(Icons.swap_horiz),
            label: "Orders",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.settings),
            label: "Settings",
          ),
        ],
      ),
    );
  }

  Widget _tabItem(String text, int index) {
    final isSelected = _selectedTab == index;
    return GestureDetector(
      onTap: () => setState(() => _selectedTab = index),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
        decoration: BoxDecoration(
          color: isSelected ? Colors.deepPurpleAccent : Colors.transparent,
          borderRadius: BorderRadius.circular(20),
        ),
        child: Text(
          text,
          style: GoogleFonts.poppins(
            fontSize: 13,
            fontWeight: FontWeight.w600,
            color: isSelected ? Colors.white : Colors.white70,
          ),
        ),
      ),
    );
  }

  Widget _buildTop10() {
    return SizedBox(
      height: 220,
      child: ListView(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 16),
        children: [
          LiveCoinCard(
            coinName: "Solana",
            imageUrl:
                "https://assets.coingecko.com/coins/images/4128/large/solana.png",
            price: 35.67,
            percentChange: 2.45,
            priceHistory: [34, 34.5, 35, 36, 35.5, 35.67],
          ),
          LiveCoinCard(
            coinName: "Bitcoin",
            imageUrl:
                "https://assets.coingecko.com/coins/images/1/large/bitcoin.png",
            price: 28750.23,
            percentChange: -1.15,
            priceHistory: [29000, 28900, 28800, 28750, 28800, 28750.23],
          ),
          LiveCoinCard(
            coinName: "Ethereum",
            imageUrl:
                "https://assets.coingecko.com/coins/images/279/large/ethereum.png",
            price: 1850.89,
            percentChange: 0.75,
            priceHistory: [1800, 1820, 1840, 1850, 1850.5, 1850.89],
          ),
        ],
      ),
    );
  }

  Widget _buildOrders() {
    return ListView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: orders.length,
      itemBuilder: (context, index) {
        final order = orders[index];
        return Container(
          margin: const EdgeInsets.only(bottom: 12),
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(16),
            color: const Color(0xFF1C1C1E),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Icon(
                    order['coin'] == "BTC"
                        ? Icons.currency_bitcoin
                        : Icons.token,
                    color: Colors.orangeAccent,
                  ),
                  const SizedBox(width: 8),
                  Text(
                    "${order['coin']} ${order['type']}",
                    style: GoogleFonts.poppins(
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                      color: Colors.white,
                    ),
                  ),
                  const Spacer(),
                  Text(
                    order['status'],
                    style: GoogleFonts.poppins(
                      fontSize: 14,
                      color: _statusColor(order['status']),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 8),
              Text(
                "Entry: ${order['entry']} USD",
                style: GoogleFonts.poppins(fontSize: 13, color: Colors.white70),
              ),
              Text(
                "SL: ${order['sl']} USD",
                style: GoogleFonts.poppins(fontSize: 13, color: Colors.white70),
              ),
              Text(
                "TP: ${order['tp']} USD",
                style: GoogleFonts.poppins(fontSize: 13, color: Colors.white70),
              ),
              if (order['pl'] != null)
                Text(
                  "P/L: ${order['pl']} USD",
                  style: GoogleFonts.poppins(
                    fontSize: 13,
                    color: Colors.greenAccent,
                  ),
                ),
            ],
          ),
        );
      },
    );
  }
}

class NeonCard extends StatelessWidget {
  final Widget child;

  const NeonCard({super.key, required this.child});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [Colors.purpleAccent, Colors.blueAccent, Colors.cyanAccent],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Container(
        margin: const EdgeInsets.all(2), // 👈 thickness of border
        decoration: BoxDecoration(
          color: const Color(0xFF1C1C1E).withOpacity(0.8), // glassy black bg
          borderRadius: BorderRadius.circular(14),
          boxShadow: [
            BoxShadow(
              color: Colors.purpleAccent.withOpacity(0.6),
              blurRadius: 12,
              spreadRadius: -2,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: child,
      ),
    );
  }
}
