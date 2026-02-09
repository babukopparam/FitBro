import 'package:flutter/material.dart';

import '../widgets/common_widgets.dart';
import 'add_visitor_screen.dart';
import 'visitor_details_screen.dart';

class VisitorListScreen extends StatelessWidget {
  const VisitorListScreen({super.key});

  static const routeName = '/';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const FitBroAppBar(),
      bottomNavigationBar: const FitBroBottomNav(currentIndex: 2),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                const Text(
                  'Visitor (2)',
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.w700),
                ),
                const Spacer(),
                IconButton(
                  icon: const Icon(Icons.search),
                  onPressed: () {},
                ),
                IconButton(
                  icon: const Icon(Icons.filter_alt_outlined),
                  onPressed: () {},
                ),
                FilledButton.icon(
                  onPressed: () => Navigator.pushNamed(context, AddVisitorScreen.routeName),
                  icon: const Icon(Icons.add, size: 18),
                  label: const Text('Add'),
                  style: FilledButton.styleFrom(
                    backgroundColor: const Color(0xFF16A34A),
                    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            Expanded(
              child: ListView(
                children: [
                  _VisitorCard(
                    name: 'Rahul',
                    statusLabel: 'Interested',
                    statusColor: const Color(0xFFE7F8ED),
                    statusText: const Color(0xFF16A34A),
                    visitingDate: '01 Jan 2026',
                    followUpDate: '07 Jan 2026',
                    onTap: () => Navigator.pushNamed(context, VisitorDetailsScreen.routeName),
                  ),
                  const SizedBox(height: 12),
                  _VisitorCard(
                    name: 'Sofia',
                    statusLabel: 'Not Interested',
                    statusColor: const Color(0xFFFDECEC),
                    statusText: const Color(0xFFDC2626),
                    visitingDate: '01 Jan 2026',
                    followUpDate: '07 Jan 2026',
                    onTap: () => Navigator.pushNamed(context, VisitorDetailsScreen.routeName),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _VisitorCard extends StatelessWidget {
  const _VisitorCard({
    required this.name,
    required this.statusLabel,
    required this.statusColor,
    required this.statusText,
    required this.visitingDate,
    required this.followUpDate,
    required this.onTap,
  });

  final String name;
  final String statusLabel;
  final Color statusColor;
  final Color statusText;
  final String visitingDate;
  final String followUpDate;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.white,
      borderRadius: BorderRadius.circular(14),
      child: InkWell(
        borderRadius: BorderRadius.circular(14),
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(14),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(name, style: const TextStyle(fontWeight: FontWeight.w700)),
                    const SizedBox(height: 6),
                    StatusPill(
                      label: statusLabel,
                      background: statusColor,
                      foreground: statusText,
                    ),
                  ],
                ),
              ),
              Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Text('Visiting Date: $visitingDate', style: const TextStyle(fontSize: 11)),
                  const SizedBox(height: 6),
                  Text('Next Follow up: $followUpDate', style: const TextStyle(fontSize: 11)),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
