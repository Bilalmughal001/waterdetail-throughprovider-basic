import 'package:flutter/material.dart';
import 'package:percent_indicator/circular_percent_indicator.dart';
import 'package:provider/provider.dart';
import 'package:waterdrinkingdetail/waterdetailscreen.dart';
import 'package:waterdrinkingdetail/waterprovider.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final waterProvider = context.watch<WaterProvider>();

    return Scaffold(
      // appBar: AppBar(
      //   backgroundColor: Colors.blue,
      // ),
      body: SafeArea(
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [

              /// 🔵 Circular Progress
              CircularPercentIndicator(
                radius: 150,
                lineWidth: 20,
                percent: waterProvider.glassCount / waterProvider.totalGlasses,
                progressColor: Colors.blue,
                backgroundColor: Colors.grey.shade300,
                circularStrokeCap: CircularStrokeCap.round,
                center: Text(
                  "${waterProvider.glassCount} Glass${waterProvider.glassCount > 1 ? 'es' : ''}",
                  style: const TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),

              const SizedBox(height: 40),

              /// 🥛 Add Glass Button
              ElevatedButton.icon(
                onPressed: () {
                  waterProvider.addGlass();
                },
                icon: const Icon(Icons.local_drink),
                label: const Text("Add Glass"),
                style: ElevatedButton.styleFrom(
                  padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 15),
                  textStyle: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
              ),
            SizedBox(height: 30,),
              ElevatedButton.icon(
                onPressed: () {
                 Navigator.push(context, MaterialPageRoute(builder: (context)=>WaterDetailScreen()));
                },
                icon: const Icon(Icons.local_drink),
                label: const Text("Water Drinking Detail"),
                style: ElevatedButton.styleFrom(
                  padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 15),
                  textStyle: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
