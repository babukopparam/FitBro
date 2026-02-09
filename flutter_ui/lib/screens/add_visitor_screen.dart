import 'package:flutter/material.dart';

import '../widgets/common_widgets.dart';

class AddVisitorScreen extends StatelessWidget {
  const AddVisitorScreen({super.key});

  static const routeName = '/add-visitor';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const FitBroAppBar(showBack: true, title: 'Add Visitor'),
      bottomNavigationBar: const FitBroBottomNav(currentIndex: 2),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const _FieldLabel('Name'),
            TextField(decoration: const InputDecoration(hintText: 'Ex. Rahul')),
            const SizedBox(height: 12),
            const _FieldLabel('Gender'),
            Row(
              children: [
                _GenderOption(label: 'Male', selected: true),
                const SizedBox(width: 12),
                _GenderOption(label: 'Female', selected: false),
              ],
            ),
            const SizedBox(height: 12),
            const _FieldLabel('Mobile No.'),
            TextField(decoration: const InputDecoration(hintText: 'Ex. 9111888813')),
            const SizedBox(height: 12),
            const _FieldLabel('Email'),
            TextField(decoration: const InputDecoration(hintText: 'Ex. Rahul12@gmail.com')),
            const SizedBox(height: 12),
            const _FieldLabel('Visiting Date'),
            TextField(
              decoration: InputDecoration(
                hintText: '12 Jun 2025',
                suffixIcon: Icon(Icons.calendar_today, color: Colors.grey.shade600),
              ),
            ),
            const SizedBox(height: 12),
            const _FieldLabel('Refer by'),
            TextField(decoration: const InputDecoration(hintText: 'Ex. Rajesh')),
            const SizedBox(height: 12),
            const _FieldLabel('Interested Membership Plan'),
            const _DropdownField(label: 'Select'),
            const SizedBox(height: 12),
            const _FieldLabel('Fitness Goal'),
            const _DropdownField(label: 'Select'),
            const SizedBox(height: 12),
            const _FieldLabel('Address'),
            TextField(decoration: const InputDecoration(hintText: 'Ex. 123 Main St, City, State, Zip')),
            const SizedBox(height: 18),
            SizedBox(
              width: double.infinity,
              child: FilledButton(
                onPressed: () {},
                style: FilledButton.styleFrom(
                  backgroundColor: const Color(0xFF16A34A),
                  padding: const EdgeInsets.symmetric(vertical: 12),
                ),
                child: const Text('Save', style: TextStyle(fontWeight: FontWeight.w600)),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _FieldLabel extends StatelessWidget {
  const _FieldLabel(this.text);

  final String text;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 6),
      child: Text(
        text,
        style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w600, color: Color(0xFF374151)),
      ),
    );
  }
}

class _GenderOption extends StatelessWidget {
  const _GenderOption({required this.label, required this.selected});

  final String label;
  final bool selected;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Container(
          width: 16,
          height: 16,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            border: Border.all(color: selected ? const Color(0xFF16A34A) : const Color(0xFF9CA3AF)),
          ),
          child: selected
              ? Center(
                  child: Container(
                    width: 8,
                    height: 8,
                    decoration: const BoxDecoration(shape: BoxShape.circle, color: Color(0xFF16A34A)),
                  ),
                )
              : null,
        ),
        const SizedBox(width: 6),
        Text(label),
      ],
    );
  }
}

class _DropdownField extends StatelessWidget {
  const _DropdownField({required this.label});

  final String label;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: const Color(0xFFE5E7EB)),
      ),
      child: Row(
        children: [
          Text(label, style: const TextStyle(color: Color(0xFF6B7280))),
          const Spacer(),
          const Icon(Icons.expand_more, color: Color(0xFF6B7280)),
        ],
      ),
    );
  }
}
