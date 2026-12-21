import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import '../providers/tagihan_provider.dart';
import '../theme/app_colors.dart';
import '../widgets/header_app_bar.dart';
import '../widgets/tagihan_card.dart';
import 'detail_tagihan_screen.dart';

class BerandaScreen extends StatelessWidget {
  const BerandaScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<TagihanProvider>();

    return Scaffold(
      appBar: const HeaderAppBar(judul: 'CatatBayar'),
      body: _buildBody(context, provider),
    );
  }

  Widget _buildBody(BuildContext context, TagihanProvider provider) {
    if (provider.isLoading) {
      return const Center(child: CircularProgressIndicator());
    }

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

    final rupiah = NumberFormat.currency(
      locale: 'id_ID',
      symbol: 'Rp ',
      decimalDigits: 0,
    );
    final terdekat = provider.belumBayar.take(3).toList();

    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            gradient: const LinearGradient(
              colors: [AppColors.teal, AppColors.tealGelap],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
            borderRadius: BorderRadius.circular(20),
            border: Border.all(color: AppColors.cokelatTua, width: 2),
            boxShadow: const [
              BoxShadow(
                color: AppColors.bayanganCokelat,
                blurRadius: 0,
                offset: Offset(3, 4),
              ),
            ],
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'Total belum dibayar',
                style: TextStyle(color: AppColors.krem),
              ),
              const SizedBox(height: 8),
              Text(
                rupiah.format(provider.totalBelumBayar),
                style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                      fontWeight: FontWeight.w800,
                      color: AppColors.amber,
                    ),
              ),
              const SizedBox(height: 4),
              Text(
                '${provider.belumBayar.length} tagihan belum lunas',
                style: TextStyle(
                  color: AppColors.krem.withValues(alpha: 0.9),
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 16),
        Text(
          'Jatuh tempo terdekat',
          style: Theme.of(context).textTheme.titleMedium,
        ),
        const SizedBox(height: 8),
        if (terdekat.isEmpty)
          const Padding(
            padding: EdgeInsets.all(24),
            child: Center(child: Text('Tidak ada tagihan yang belum dibayar.')),
          )
        else
          ...terdekat.map(
            (t) => TagihanCard(
              tagihan: t,
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => DetailTagihanScreen(tagihan: t),
                  ),
                );
              },
            ),
          ),
      ],
    );
  }
}