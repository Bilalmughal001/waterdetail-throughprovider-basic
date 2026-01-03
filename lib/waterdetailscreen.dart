import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:percent_indicator/circular_percent_indicator.dart';
import 'package:waterdrinkingdetail/waterprovider.dart';

class WaterDetailScreen extends StatelessWidget {
  const WaterDetailScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final waterProvider = context.watch<WaterProvider>();
    final remainingGlasses = waterProvider.totalGlasses - waterProvider.glassCount;
    final percent = waterProvider.glassCount / waterProvider.totalGlasses;

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          "Water Details",
          style: TextStyle(color: Colors.white),
        ),
        backgroundColor: Colors.blue,
        centerTitle: true, // ← centers the title
        iconTheme: const IconThemeData(
          color: Colors.white, // ← sets back arrow color
        ),
      ),


      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [

              /// 🔵 Circular Progress
              CircularPercentIndicator(
                radius: 150,
                lineWidth: 20,
                percent: percent > 1 ? 1 : percent,
                progressColor: Colors.blue,
                backgroundColor: Colors.grey.shade300,
                circularStrokeCap: CircularStrokeCap.round,
                center: Text(
                  "${(percent * 100).toInt()}%",
                  style: const TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),

              const SizedBox(height: 30),

              /// 💧 Water Details
              Text(
                "Glasses Drunk: ${waterProvider.glassCount}",
                style: const TextStyle(fontSize: 20),
              ),
              const SizedBox(height: 10),
              Text(
                "Glasses Remaining: $remainingGlasses",
                style: const TextStyle(fontSize: 20),
              ),
              const SizedBox(height: 20),

              /// 🥤 Motivational Message
              Text(
                remainingGlasses > 0
                    ? "Keep going! Stay Hydrated 💧"
                    : "Great! You've completed your goal 🎉",
                style: const TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w500,
                  color: Colors.blue,
                ),
                textAlign: TextAlign.center,
              ),

              const SizedBox(height: 30),

              /// 🔄 Back Button
              ElevatedButton(
                onPressed: () {
                  Navigator.pop(context);
                },
                child: const Text("Back"),
                style: ElevatedButton.styleFrom(
                  padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 15),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
