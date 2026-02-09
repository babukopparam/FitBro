import 'package:flutter/material.dart';

import '../widgets/common_widgets.dart';

class EditVisitorScreen extends StatelessWidget {
  const EditVisitorScreen({super.key});

  static const routeName = '/edit-visitor';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const FitBroAppBar(showBack: true, title: 'Edit Visitor'),
      bottomNavigationBar: const FitBroBottomNav(currentIndex: 2),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const _FieldLabel('Name'),
            TextFormField(initialValue: 'Rahul'),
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
            TextFormField(initialValue: '9111888813'),
            const SizedBox(height: 12),
            const _FieldLabel('Email'),
            TextFormField(initialValue: 'Rahul12@gmail.com'),
            const SizedBox(height: 12),
            const _FieldLabel('Visiting Date'),
            TextFormField(
              initialValue: '12 Jun 2025',
              decoration: InputDecoration(
                suffixIcon: Icon(Icons.calendar_today, color: Colors.grey.shade600),
              ),
            ),
            const SizedBox(height: 12),
            const _FieldLabel('Refer by'),
            TextFormField(initialValue: 'Rajesh'),
            const SizedBox(height: 12),
            const _FieldLabel('Interested Membership Plan'),
            const _DropdownField(label: 'Fitpro Lite'),
            const SizedBox(height: 12),
            const _FieldLabel('Fitness Goal'),
            const _DropdownField(label: 'Weight Loss'),
            const SizedBox(height: 12),
            const _FieldLabel('Address'),
            TextFormField(initialValue: '123 Main street Bangalore'),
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
          Text(label, style: const TextStyle(color: Color(0xFF111827))),
          const Spacer(),
          const Icon(Icons.expand_more, color: Color(0xFF6B7280)),
        ],
      ),
    );
  }
}
