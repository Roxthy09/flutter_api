import 'package:flutter/material.dart';
import 'package:xii_rpl_3/model/jadwal_sholat.dart';
import 'package:xii_rpl_3/service/jadwal_service.dart';
import 'package:xii_rpl_3/pages/jadwal_sholat/jadwal_detail_screen.dart';

class JadwalScreen extends StatelessWidget {
  const JadwalScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<List<JadwalModel>>(
      future: JadwalService.fetchJadwal(),
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting)
          return const Center(child: CircularProgressIndicator());
        if (snapshot.hasError)
          return Center(child: Text('Error: ${snapshot.error}'));

        final jadwals = snapshot.data ?? [];

        return ListView.builder(
          padding: const EdgeInsets.all(12),
          itemCount: jadwals.length,
          itemBuilder: (context, index) {
            final jadwal = jadwals[index];
            return InkWell(
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => JadwalDetailScreen(jadwal: jadwal),
                  ),
                );
              },
              child: Card(
                color: Colors.white,
                elevation: 4,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16),
                ),
                margin: const EdgeInsets.symmetric(vertical: 8),
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        '🗓️ ${jadwal.tanggal}',
                        style: const TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                          color: Colors.teal,
                        ),
                      ),
                      const SizedBox(height: 12),
                      GridView.count(
                        crossAxisCount: 2,
                        physics: const NeverScrollableScrollPhysics(),
                        shrinkWrap: true,
                        childAspectRatio: 4,
                        children: [
                          _buildGridWaktu('Imsyak', jadwal.imsyak),
                          _buildGridWaktu('Shubuh', jadwal.shubuh),
                          _buildGridWaktu('Terbit', jadwal.terbit),
                          _buildGridWaktu('Dhuha', jadwal.dhuha),
                          _buildGridWaktu('Dzuhur', jadwal.dzuhur),
                          _buildGridWaktu('Ashar', jadwal.ashr),
                          _buildGridWaktu('Maghrib', jadwal.magrib),
                          _buildGridWaktu('Isya', jadwal.isya),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            );
          },
        );
      },
    );
  }

  Widget _buildGridWaktu(String label, String waktu) {
    return Row(
      children: [
        const Icon(Icons.access_time, size: 18, color: Colors.teal),
        const SizedBox(width: 6),
        Expanded(
          child: Text(
            '$label: $waktu',
            style: const TextStyle(fontSize: 14),
          ),
        ),
      ],
    );
  }
}