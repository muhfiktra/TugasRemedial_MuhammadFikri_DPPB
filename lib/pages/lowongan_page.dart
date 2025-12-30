import 'package:flutter/material.dart';
import '../data/lowongan_dummy.dart';

class LowonganPage extends StatelessWidget {
  const LowonganPage({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: lowonganList.length,
      itemBuilder: (context, index) {
        final item = lowonganList[index];

        return Card(
          elevation: 3,
          margin: const EdgeInsets.only(bottom: 12),
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  item['posisi'].toString(),
                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 6),
                Text(item['perusahaan'].toString()),
                const SizedBox(height: 6),
                Row(
                  children: [
                    const Icon(Icons.location_on, size: 16),
                    const SizedBox(width: 4),
                    Text(item['lokasi'].toString()),
                    const SizedBox(width: 16),
                    const Icon(Icons.schedule, size: 16),
                    const SizedBox(width: 4),
                    Text(item['tipe'].toString()),
                  ],
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
