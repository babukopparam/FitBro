import 'package:flutter/material.dart';

import '../widgets/common_widgets.dart';
import 'edit_visitor_screen.dart';

class VisitorDetailsScreen extends StatefulWidget {
  const VisitorDetailsScreen({super.key});

  static const routeName = '/visitor-details';

  @override
  State<VisitorDetailsScreen> createState() => _VisitorDetailsScreenState();
}

class _VisitorDetailsScreenState extends State<VisitorDetailsScreen> {
  bool showFollowUp = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const FitBroAppBar(showBack: true, title: 'Visitor Details'),
      bottomNavigationBar: const FitBroBottomNav(currentIndex: 2),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                SectionChip(
                  label: 'Personal Details',
                  selected: !showFollowUp,
                  onTap: () => setState(() => showFollowUp = false),
                ),
                const SizedBox(width: 8),
                SectionChip(
                  label: 'Follow Up',
                  selected: showFollowUp,
                  onTap: () => setState(() => showFollowUp = true),
                ),
              ],
            ),
            const SizedBox(height: 12),
            Expanded(
              child: showFollowUp ? _FollowUpList(onFilter: _showFilterSheet) : const _PersonalDetails(),
            ),
            if (showFollowUp)
              Padding(
                padding: const EdgeInsets.only(top: 12),
                child: SizedBox(
                  width: double.infinity,
                  child: FilledButton(
                    onPressed: () {},
                    style: FilledButton.styleFrom(
                      backgroundColor: const Color(0xFF16A34A),
                      padding: const EdgeInsets.symmetric(vertical: 12),
                    ),
                    child: const Text('Create Follow up'),
                  ),
                ),
              )
            else
              Padding(
                padding: const EdgeInsets.only(top: 12),
                child: Row(
                  children: [
                    Expanded(
                      child: FilledButton(
                        onPressed: () => Navigator.pushNamed(context, EditVisitorScreen.routeName),
                        style: FilledButton.styleFrom(
                          backgroundColor: const Color(0xFF16A34A),
                          padding: const EdgeInsets.symmetric(vertical: 12),
                        ),
                        child: const Text('Edit Visitor'),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: FilledButton(
                        onPressed: _showDeleteSheet,
                        style: FilledButton.styleFrom(
                          backgroundColor: const Color(0xFFDC2626),
                          padding: const EdgeInsets.symmetric(vertical: 12),
                        ),
                        child: const Text('Delete Visitor'),
                      ),
                    ),
                  ],
                ),
              ),
          ],
        ),
      ),
    );
  }

  void _showFilterSheet() {
    showModalBottomSheet(
      context: context,
      showDragHandle: false,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (_) => const _FilterSheet(),
    );
  }

  void _showDeleteSheet() {
    showModalBottomSheet(
      context: context,
      showDragHandle: false,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (_) => _DeleteSheet(
        onConfirm: () {
          Navigator.pop(context);
          _showSuccessSheet();
        },
      ),
    );
  }

  void _showSuccessSheet() {
    showModalBottomSheet(
      context: context,
      showDragHandle: false,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (_) => const _ResultSheet(
        success: true,
        title: 'Success',
        message: 'Member Babu Deleted successfully',
      ),
    );
  }
}

class _PersonalDetails extends StatelessWidget {
  const _PersonalDetails();

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(14)),
      child: const Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          InfoRow(label: 'Name', value: 'Rahul'),
          InfoRow(label: 'Gender', value: 'Male'),
          InfoRow(label: 'Mobile No.', value: '9111888813'),
          InfoRow(label: 'Email', value: 'Rahul12@gmail.com'),
          InfoRow(label: 'Visiting date', value: '12 Jun 2025'),
          InfoRow(label: 'Refer by', value: 'Rajesh'),
          InfoRow(label: 'Interested Membership Plan', value: 'Fit Bro Lite'),
          InfoRow(label: 'Fitness Goal', value: 'Weight Loss'),
          InfoRow(label: 'Address', value: 'Koramangala, Bangalore'),
        ],
      ),
    );
  }
}

class _FollowUpList extends StatelessWidget {
  const _FollowUpList({required this.onFilter});

  final VoidCallback onFilter;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Align(
          alignment: Alignment.centerRight,
          child: OutlinedButton.icon(
            onPressed: onFilter,
            icon: const Icon(Icons.tune, size: 16),
            label: const Text('Filter'),
          ),
        ),
        Expanded(
          child: ListView(
            children: const [
              _FollowUpCard(
                date: '05 Nov 2025, 5:00 AM',
                by: 'Rahul Patel',
                status: 'Follow up later',
                statusColor: Color(0xFFF3E8FF),
                statusText: Color(0xFF7C3AED),
                nextFollowUp: '20-12-2025',
                note:
                    'Visited gym, discussed plans & fees. Interested but needs time to decide.',
              ),
              SizedBox(height: 12),
              _FollowUpCard(
                date: '06 Nov 2025, 3:30 PM',
                by: 'Sarah Kim',
                status: 'Not-Interested',
                statusColor: Color(0xFFFDECEC),
                statusText: Color(0xFFDC2626),
                note: 'Joined somewhere else',
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _FollowUpCard extends StatelessWidget {
  const _FollowUpCard({
    required this.date,
    required this.by,
    required this.status,
    required this.statusColor,
    required this.statusText,
    required this.note,
    this.nextFollowUp,
  });

  final String date;
  final String by;
  final String status;
  final Color statusColor;
  final Color statusText;
  final String note;
  final String? nextFollowUp;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(14)),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Text(date, style: const TextStyle(fontSize: 11, color: Color(0xFF6B7280))),
              const Spacer(),
              Text('By $by', style: const TextStyle(fontSize: 11, color: Color(0xFF6B7280))),
            ],
          ),
          const SizedBox(height: 10),
          Row(
            children: [
              StatusPill(label: status, background: statusColor, foreground: statusText),
              const SizedBox(width: 8),
              if (nextFollowUp != null)
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                  decoration: BoxDecoration(
                    color: const Color(0xFFEFF6FF),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Text('Next follow-up: $nextFollowUp', style: const TextStyle(fontSize: 10)),
                ),
            ],
          ),
          const SizedBox(height: 10),
          Text(note, style: const TextStyle(fontSize: 12, color: Color(0xFF4B5563))),
        ],
      ),
    );
  }
}

class _FilterSheet extends StatelessWidget {
  const _FilterSheet();

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 12, 16, 24),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const Text('Filter', style: TextStyle(fontSize: 16, fontWeight: FontWeight.w700)),
              const Spacer(),
              IconButton(
                icon: const Icon(Icons.close),
                onPressed: () => Navigator.pop(context),
              ),
            ],
          ),
          const SizedBox(height: 8),
          const Text('Status', style: TextStyle(fontWeight: FontWeight.w600)),
          const SizedBox(height: 10),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: const [
              _FilterChip(label: 'Follow up', selected: true),
              _FilterChip(label: 'Interested', selected: false),
              _FilterChip(label: 'Not Interested', selected: false),
              _FilterChip(label: 'Converted', selected: false),
            ],
          ),
          const SizedBox(height: 16),
          const Text('Follow up date range', style: TextStyle(fontWeight: FontWeight.w600)),
          const SizedBox(height: 10),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: const [
              _FilterChip(label: 'Today', selected: false),
              _FilterChip(label: 'Last 3 days', selected: false),
              _FilterChip(label: 'Last 7 days', selected: false),
              _FilterChip(label: 'Last month', selected: true),
              _FilterChip(label: 'All', selected: false),
            ],
          ),
          const SizedBox(height: 20),
          SizedBox(
            width: double.infinity,
            child: FilledButton(
              onPressed: () => Navigator.pop(context),
              style: FilledButton.styleFrom(
                backgroundColor: const Color(0xFF16A34A),
                padding: const EdgeInsets.symmetric(vertical: 12),
              ),
              child: const Text('Apply filters'),
            ),
          ),
        ],
      ),
    );
  }
}

class _FilterChip extends StatelessWidget {
  const _FilterChip({required this.label, required this.selected});

  final String label;
  final bool selected;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      decoration: BoxDecoration(
        color: selected ? const Color(0xFF16A34A) : Colors.white,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: const Color(0xFFE5E7EB)),
      ),
      child: Text(
        label,
        style: TextStyle(
          color: selected ? Colors.white : const Color(0xFF111827),
          fontSize: 12,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }
}

class _DeleteSheet extends StatelessWidget {
  const _DeleteSheet({required this.onConfirm});

  final VoidCallback onConfirm;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 12, 16, 24),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Row(
            children: [
              const Text('Delete Visitor', style: TextStyle(fontSize: 16, fontWeight: FontWeight.w700)),
              const Spacer(),
              IconButton(icon: const Icon(Icons.close), onPressed: () => Navigator.pop(context)),
            ],
          ),
          const SizedBox(height: 8),
          const Icon(Icons.delete_forever, size: 48, color: Color(0xFF6B7280)),
          const SizedBox(height: 8),
          const Text('Are you sure?', style: TextStyle(fontWeight: FontWeight.w700)),
          const SizedBox(height: 6),
          const Text(
            'Are you sure you want to delete this babu, you can\'t undo this action',
            textAlign: TextAlign.center,
            style: TextStyle(fontSize: 12, color: Color(0xFF6B7280)),
          ),
          const SizedBox(height: 12),
          OutlinedButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('No! Thanks'),
          ),
          const SizedBox(height: 8),
          SizedBox(
            width: double.infinity,
            child: FilledButton(
              onPressed: onConfirm,
              style: FilledButton.styleFrom(backgroundColor: const Color(0xFF16A34A)),
              child: const Text('Yes! Delete'),
            ),
          ),
        ],
      ),
    );
  }
}

class _ResultSheet extends StatelessWidget {
  const _ResultSheet({required this.success, required this.title, required this.message});

  final bool success;
  final String title;
  final String message;

  @override
  Widget build(BuildContext context) {
    final color = success ? const Color(0xFF16A34A) : const Color(0xFFDC2626);
    final icon = success ? Icons.check_circle : Icons.cancel;
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 12, 16, 24),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Row(
            children: [
              const Spacer(),
              IconButton(icon: const Icon(Icons.close), onPressed: () => Navigator.pop(context)),
            ],
          ),
          Icon(icon, size: 72, color: color),
          const SizedBox(height: 8),
          Text(title, style: TextStyle(fontSize: 18, fontWeight: FontWeight.w700, color: color)),
          const SizedBox(height: 6),
          Text(message, textAlign: TextAlign.center, style: const TextStyle(color: Color(0xFF6B7280))),
          const SizedBox(height: 12),
        ],
      ),
    );
  }
}
