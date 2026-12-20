import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/tagihan_provider.dart';
import '../widgets/tagihan_card.dart';
import 'form_tagihan_screen.dart';
import 'detail_tagihan_screen.dart';

class DaftarTagihanScreen extends StatelessWidget {
  const DaftarTagihanScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<TagihanProvider>();

    return Scaffold(
      appBar: AppBar(title: const Text('Daftar Tagihan')),
      body: _buildBody(context, provider),
      floatingActionButton: FloatingActionButton(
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

    // 3. Keadaan data kosong
    if (provider.daftarTagihan.isEmpty) {
      return const Center(child: Text('Belum ada tagihan.'));
    }

    // 4. Ada data
    return ListView.builder(
      padding: const EdgeInsets.all(8),
      itemCount: provider.daftarTagihan.length,
      itemBuilder: (context, index) {
        final tagihan = provider.daftarTagihan[index];
        return TagihanCard(
          tagihan: tagihan,
          onTap: () {
            Navigator.push(
              context,
              MaterialPageRoute(
               builder: (_) => DetailTagihanScreen(tagihan: tagihan),
              ),
            );
          },
        );
      },
    );
  }
}