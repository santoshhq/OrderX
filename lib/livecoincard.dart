import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:syncfusion_flutter_charts/sparkcharts.dart';

class LiveCoinCard extends StatelessWidget {
  final String coinName;
  final String imageUrl;
  final double price;
  final double percentChange;
  final List<double> priceHistory;

  const LiveCoinCard({
    super.key,
    required this.coinName,
    required this.imageUrl,
    required this.price,
    required this.percentChange,
    required this.priceHistory,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 200,
      margin: const EdgeInsets.only(right: 14),
      child: Stack(
        children: [
          // Glassmorphism background with blur
          ClipRRect(
            borderRadius: BorderRadius.circular(18),
            child: BackdropFilter(
              filter: ImageFilter.blur(sigmaX: 20, sigmaY: 20),
              child: Container(
                decoration: BoxDecoration(
                  color: Colors.black.withOpacity(0.7),
                  borderRadius: BorderRadius.circular(18),
                ),
              ),
            ),
          ),

          // Neon Gradient Border
          Container(
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(18),
              border: Border.all(width: 2, color: Colors.transparent),
              gradient: LinearGradient(
                colors: [
                  Colors.purpleAccent.withOpacity(0.8),
                  Colors.blueAccent.withOpacity(0.8),
                  Colors.cyanAccent.withOpacity(0.8),
                ],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
            ),
          ),

          // Card Content
          Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // 🔹 Logo + Name
                Row(
                  children: [
                    Image.network(imageUrl, height: 28),
                    const SizedBox(width: 8),
                    Text(
                      coinName,
                      style: GoogleFonts.poppins(
                        fontSize: 14,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 12),

                // 🔹 Current Price
                Text(
                  "\$${price.toStringAsFixed(2)}",
                  style: GoogleFonts.poppins(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),

                // 🔹 Change %
                Text(
                  "${percentChange.toStringAsFixed(2)}%",
                  style: GoogleFonts.poppins(
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                    color: percentChange >= 0
                        ? Colors.greenAccent
                        : Colors.redAccent,
                  ),
                ),

                const Spacer(),

                // 🔹 Sparkline Chart
                if (priceHistory.isNotEmpty)
                  SizedBox(
                    height: 50,
                    child: SfSparkLineChart(
                      color: (priceHistory.last >= priceHistory.first)
                          ? Colors.greenAccent
                          : Colors.redAccent,
                      data: priceHistory,
                      axisLineColor: Colors.transparent,
                    ),
                  ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
