import 'package:flutter/material.dart';

import '../data/mock_stations.dart';
import '../navigation/figma_transitions.dart';
import '../models/water_station.dart';
import '../theme/app_theme.dart';
import '../widgets/blue_page_header.dart';
import '../widgets/figma_search_bar.dart';
import '../widgets/filter_chips_row.dart';
import '../widgets/station_list_tile_card.dart';
import 'image_search_screen.dart';
import 'station_detail_screen.dart';

class StationListScreen extends StatefulWidget {
  const StationListScreen({super.key, this.embedInShell = false});

  final bool embedInShell;

  @override
  State<StationListScreen> createState() => _StationListScreenState();
}

class _StationListScreenState extends State<StationListScreen> {
  int _chip = 0;
  final _chipLabels = const ['Gần nhất', 'Miễn phí', 'Có phí'];

  List<WaterStation> get _filtered {
    var list = List<WaterStation>.from(kDemoStations);
    if (_chip == 1) list = list.where((s) => s.free).toList();
    if (_chip == 2) list = list.where((s) => !s.free).toList();
    list.sort((a, b) => a.distanceKm.compareTo(b.distanceKm));
    return list;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          BluePageHeader(
            title: 'Danh sách điểm nước',
            leading: widget.embedInShell
                ? const SizedBox(width: 48)
                : IconButton(
                    icon: const Icon(Icons.arrow_back_ios_new, color: Colors.white),
                    onPressed: () => Navigator.of(context).maybePop(),
                  ),
          ),
          Expanded(
            child: ListView(
              padding: const EdgeInsets.fromLTRB(16, 16, 16, 24),
              children: [
                FigmaSearchBar(
                  onCamera: () {
                    context.pushFigma(const ImageSearchScreen());
                  },
                ),
                const SizedBox(height: 14),
                FilterChipsRow(
                  labels: _chipLabels,
                  selectedIndex: _chip,
                  onSelected: (i) => setState(() => _chip = i),
                ),
                const SizedBox(height: 16),
                ..._filtered.map(
                  (s) => Padding(
                    padding: const EdgeInsets.only(bottom: 12),
                    child: StationListTileCard(
                      station: s,
                      onTap: () {
                        context.pushFigma(StationDetailScreen(station: s));
                      },
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        heroTag: 'fab_station_list',
        backgroundColor: AppColors.primary,
        onPressed: () {
          context.pushFigma(const ImageSearchScreen());
        },
        child: const Icon(Icons.add, color: Colors.white),
      ),
    );
  }
}
