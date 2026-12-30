import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../api.dart';
import '../app/app_providers.dart';
import '../features/ride_sharing/presentation/ride_sharing_widgets.dart';
import '../logic/format.dart';
import '../models.dart';
import '../ui.dart';

class SharedRouteScreen extends ConsumerStatefulWidget {
  const SharedRouteScreen({super.key, required this.token});

  final String token;

  @override
  ConsumerState<SharedRouteScreen> createState() => _SharedRouteScreenState();
}

class _SharedRouteScreenState extends ConsumerState<SharedRouteScreen> {
  SharedRide? _ride;
  bool _loading = true;
  String? _error;

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    setState(() {
      _loading = true;
      _error = null;
    });
    try {
      final ride = await ref
          .read(rideSharingRepositoryProvider)
          .fetchPublic(widget.token);
      if (!mounted) return;
      setState(() {
        _ride = ride;
        _loading = false;
      });
    } on ApiException catch (error) {
      if (!mounted) return;
      setState(() {
        _loading = false;
        _error = error.message;
      });
    } catch (_) {
      if (!mounted) return;
      setState(() {
        _loading = false;
        _error = 'Tautan tidak bisa dimuat.';
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final tokens = context.tokens;
    return Scaffold(
      appBar: AppBar(title: const Text('Rute Dibagikan')),
      body: _loading
          ? const Center(child: CircularProgressIndicator())
          : _error != null
          ? ListView(
              padding: const EdgeInsets.all(MotoSpacing.screen),
              children: [ErrorBox(message: _error!, onRetry: _load)],
            )
          : _buildContent(context, tokens, _ride!),
    );
  }

  Widget _buildContent(
    BuildContext context,
    MotoLogTokens tokens,
    SharedRide ride,
  ) {
    return ListView(
      padding: const EdgeInsets.all(MotoSpacing.screen),
      children: [
        Text(
          ride.title,
          style: MotoType.pageTitle.copyWith(color: tokens.textPrimary),
        ),
        const SizedBox(height: MotoSpacing.xs),
        Text(
          Format.dateTime(ride.startedAt),
          style: MotoType.captionStyle.copyWith(color: tokens.textSecondary),
        ),
        const SizedBox(height: MotoSpacing.lg),
        RideRouteMap(points: ride.routePoints),
        const SizedBox(height: MotoSpacing.lg),
        RideStatsGrid(
          distanceM: ride.distanceM,
          durationS: ride.durationS,
          avgSpeedKmh: ride.avgSpeedKmh,
          maxSpeedKmh: ride.maxSpeedKmh,
        ),
        const SizedBox(height: MotoSpacing.lg),
        Text(
          '${ride.hideEndpoints ? 'Titik awal dan akhir disembunyikan.' : 'Rute ditampilkan lengkap.'} '
          'Jumlah berhenti dan kenaikan elevasi belum tersedia.',
          style: MotoType.captionStyle.copyWith(color: tokens.textSecondary),
        ),
      ],
    );
  }
}
