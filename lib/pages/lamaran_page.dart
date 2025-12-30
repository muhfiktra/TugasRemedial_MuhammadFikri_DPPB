import 'package:flutter/material.dart';
import '../data/lamaran_dummy.dart';

class LamaranPage extends StatelessWidget {
  const LamaranPage({super.key});

  Color statusColor(String status) {
    if (status == 'Diterima') return Colors.green;
    return Colors.orange;
  }

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: lamaranList.length,
      itemBuilder: (context, index) {
        final item = lamaranList[index];

        return Card(
          elevation: 3,
          margin: const EdgeInsets.only(bottom: 12),
          child: ListTile(
            title: Text(item['posisi'].toString()),
            subtitle: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(item['perusahaan'].toString()),
                Text(item['tanggal'].toString()),
              ],
            ),
            trailing: Chip(
              label: Text(item['status'].toString()),
              backgroundColor: statusColor(item['status'].toString()),
            ),
          ),
        );
      },
    );
  }
}
