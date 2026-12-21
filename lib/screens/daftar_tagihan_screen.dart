import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/tagihan.dart';
import '../providers/tagihan_provider.dart';
import '../theme/app_colors.dart';
import '../widgets/header_app_bar.dart';
import '../widgets/tagihan_card.dart';
import 'form_tagihan_screen.dart';
import 'detail_tagihan_screen.dart';

class DaftarTagihanScreen extends StatefulWidget {
  const DaftarTagihanScreen({super.key});

  @override
  State<DaftarTagihanScreen> createState() => _DaftarTagihanScreenState();
}

class _DaftarTagihanScreenState extends State<DaftarTagihanScreen> {
  String _kataCari = '';
  String _filterStatus = 'Semua'; // Semua, Belum bayar, Lunas

  List<Tagihan> _saring(List<Tagihan> semua) {
    return semua.where((t) {
      final cocokNama = t.nama.toLowerCase().contains(_kataCari.toLowerCase());
      final cocokStatus = _filterStatus == 'Semua' ||
          (_filterStatus == 'Lunas' && t.sudahBayar) ||
          (_filterStatus == 'Belum bayar' && !t.sudahBayar);
      return cocokNama && cocokStatus;
    }).toList();
  }

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<TagihanProvider>();

    return Scaffold(
      appBar: const HeaderAppBar(judul: 'Daftar Tagihan'),
      body: _buildBody(context, provider),
      floatingActionButton: FloatingActionButton(
        backgroundColor: AppColors.amber,
        foregroundColor: Colors.black87,
        shape: const CircleBorder(),
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => const FormTagihanScreen()),
          );
        },
        child: const Icon(Icons.add),
      ),
    );
  }

  Widget _buildBody(BuildContext context, TagihanProvider provider) {
    // 1. Keadaan memuat
    if (provider.isLoading) {
      return const Center(child: CircularProgressIndicator());
    }

    // 2. Keadaan galat
    if (provider.errorMessage != null) {
      return Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(provider.errorMessage!, textAlign: TextAlign.center),
            const SizedBox(height: 12),
            ElevatedButton(
              onPressed: provider.muatTagihan,
              child: const Text('Coba lagi'),
            ),
          ],
        ),
      );
    }

    // 3. Keadaan data kosong (belum ada tagihan sama sekali)
    if (provider.daftarTagihan.isEmpty) {
      return const Center(child: Text('Belum ada tagihan.'));
    }

    // 4. Ada data: tampilkan pencarian, filter, dan daftar
    final hasil = _saring(provider.daftarTagihan);

    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(12, 12, 12, 4),
          child: TextField(
            onChanged: (value) => setState(() => _kataCari = value),
            decoration: const InputDecoration(
              hintText: 'Cari nama tagihan',
              prefixIcon: Icon(Icons.search),
              border: OutlineInputBorder(),
              isDense: true,
            ),
          ),
        ),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 12),
          child: Row(
            children: ['Semua', 'Belum bayar', 'Lunas'].map((status) {
              return Padding(
                padding: const EdgeInsets.only(right: 8),
                child: ChoiceChip(
                  label: Text(status),
                  selected: _filterStatus == status,
                  onSelected: (_) => setState(() => _filterStatus = status),
                ),
              );
            }).toList(),
          ),
        ),
        Expanded(
          child: hasil.isEmpty
              ? const Center(child: Text('Tidak ada tagihan yang cocok.'))
              : ListView.builder(
                  padding: const EdgeInsets.all(8),
                  itemCount: hasil.length,
                  itemBuilder: (context, index) {
                    final tagihan = hasil[index];
                    return TagihanCard(
                      tagihan: tagihan,
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) =>
                                DetailTagihanScreen(tagihan: tagihan),
                          ),
                        );
                      },
                    );
                  },
                ),
        ),
      ],
    );
  }
}