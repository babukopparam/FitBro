import 'package:flutter/material.dart';
import '../../models/membership_plan.dart';
import '../../theme/app_theme.dart';
import '../../widgets/app_bar_widget.dart';

class AddMembershipPlanScreen extends StatefulWidget {
  final MembershipPlan? existingPlan; // null for add, non-null for edit

  const AddMembershipPlanScreen({super.key, this.existingPlan});

  bool get isEditing => existingPlan != null;

  @override
  State<AddMembershipPlanScreen> createState() =>
      _AddMembershipPlanScreenState();
}

class _AddMembershipPlanScreenState extends State<AddMembershipPlanScreen> {
  final _formKey = GlobalKey<FormState>();
  late TextEditingController _nameController;
  late TextEditingController _priceController;
  late TextEditingController _descriptionController;
  String _planType = 'Regular';
  String? _selectedDuration;

  final List<Map<String, dynamic>> _durationOptions = [
    {'label': '1 Month', 'months': 1},
    {'label': '3 Months', 'months': 3},
    {'label': '6 Months', 'months': 6},
    {'label': '12 Months', 'months': 12},
    {'label': '24 Months', 'months': 24},
  ];

  @override
  void initState() {
    super.initState();
    _nameController =
        TextEditingController(text: widget.existingPlan?.name ?? '');
    _priceController = TextEditingController(
      text: widget.existingPlan?.price.toStringAsFixed(0) ?? '',
    );
    _descriptionController =
        TextEditingController(text: widget.existingPlan?.description ?? '');
    _planType = widget.existingPlan?.planType ?? 'Regular';
    _selectedDuration = widget.existingPlan?.duration;
  }

  @override
  void dispose() {
    _nameController.dispose();
    _priceController.dispose();
    _descriptionController.dispose();
    super.dispose();
  }

  void _showDurationPicker() {
    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
      ),
      builder: (context) {
        return _DurationBottomSheet(
          options: _durationOptions,
          selectedDuration: _selectedDuration,
          onSelected: (duration) {
            setState(() => _selectedDuration = duration);
            Navigator.pop(context);
          },
        );
      },
    );
  }

  void _handleSave() {
    if (_formKey.currentState?.validate() ?? false) {
      // TODO: API integration - save the plan
      final plan = MembershipPlan(
        id: widget.existingPlan?.id ?? '',
        name: _nameController.text,
        planType: _planType,
        price: double.tryParse(_priceController.text) ?? 0,
        duration: _selectedDuration ?? '',
        description: _descriptionController.text,
        isActive: widget.existingPlan?.isActive ?? true,
      );
      Navigator.pop(context, plan);
    }
  }

  @override
  Widget build(BuildContext context) {
    final title = widget.isEditing
        ? 'Edit Membership Plan'
        : 'Add Membership Plan';

    return Scaffold(
      appBar: FitBroAppBar(
        showLogo: true,
        actions: [
          IconButton(
            icon: const Icon(Icons.notifications_outlined),
            onPressed: () {},
          ),
          IconButton(
            icon: const Icon(Icons.search),
            onPressed: () {},
          ),
        ],
      ),
      body: Column(
        children: [
          // Sub-header with back
          Padding(
            padding: const EdgeInsets.fromLTRB(4, 8, 16, 0),
            child: Row(
              children: [
                IconButton(
                  icon: const Icon(Icons.chevron_left, size: 28),
                  onPressed: () => Navigator.pop(context),
                ),
                Text(
                  title,
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
          ),
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(16),
              child: Form(
                key: _formKey,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Name
                    _buildLabel('Name'),
                    TextFormField(
                      controller: _nameController,
                      decoration: const InputDecoration(
                        hintText: 'Ex. Fitbro',
                      ),
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return 'Please enter a plan name';
                        }
                        return null;
                      },
                    ),
                    const SizedBox(height: 16),

                    // Plan Type
                    _buildLabel('Plan Type'),
                    Row(
                      children: [
                        _buildRadioOption('Regular'),
                        const SizedBox(width: 24),
                        _buildRadioOption('Offer'),
                      ],
                    ),
                    const SizedBox(height: 16),

                    // Price
                    _buildLabel('Price'),
                    TextFormField(
                      controller: _priceController,
                      decoration: const InputDecoration(
                        hintText: 'Ex. 2499',
                      ),
                      keyboardType: TextInputType.number,
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return 'Please enter a price';
                        }
                        return null;
                      },
                    ),
                    const SizedBox(height: 16),

                    // Duration
                    _buildLabel('Duration'),
                    GestureDetector(
                      onTap: _showDurationPicker,
                      child: Container(
                        width: double.infinity,
                        padding: const EdgeInsets.symmetric(
                            horizontal: 16, vertical: 14),
                        decoration: BoxDecoration(
                          color: AppColors.white,
                          border: Border.all(color: AppColors.grey300),
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              _selectedDuration ?? 'Select',
                              style: TextStyle(
                                color: _selectedDuration != null
                                    ? AppColors.textPrimary
                                    : AppColors.grey400,
                                fontSize: 16,
                              ),
                            ),
                            const Icon(Icons.keyboard_arrow_down,
                                color: AppColors.grey600),
                          ],
                        ),
                      ),
                    ),
                    const SizedBox(height: 16),

                    // Description
                    _buildLabel('Description'),
                    TextFormField(
                      controller: _descriptionController,
                      decoration: const InputDecoration(
                        hintText: 'Write plan detail here',
                      ),
                      maxLines: 3,
                    ),
                    const SizedBox(height: 32),

                    // Save Button
                    SizedBox(
                      width: double.infinity,
                      child: ElevatedButton(
                        onPressed: _handleSave,
                        style: ElevatedButton.styleFrom(
                          backgroundColor: AppColors.red,
                          minimumSize: const Size(double.infinity, 48),
                        ),
                        child: const Text('Save'),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildLabel(String text) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Text(
        text,
        style: const TextStyle(
          fontSize: 14,
          fontWeight: FontWeight.w500,
          color: AppColors.textPrimary,
        ),
      ),
    );
  }

  Widget _buildRadioOption(String value) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Radio<String>(
          value: value,
          groupValue: _planType,
          activeColor: AppColors.primary,
          onChanged: (val) {
            if (val != null) setState(() => _planType = val);
          },
        ),
        Text(
          value,
          style: const TextStyle(fontSize: 14),
        ),
      ],
    );
  }
}

class _DurationBottomSheet extends StatelessWidget {
  final List<Map<String, dynamic>> options;
  final String? selectedDuration;
  final ValueChanged<String> onSelected;

  const _DurationBottomSheet({
    required this.options,
    this.selectedDuration,
    required this.onSelected,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                'Duration',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
              IconButton(
                icon: const Icon(Icons.close),
                onPressed: () => Navigator.pop(context),
              ),
            ],
          ),
          const SizedBox(height: 8),
          ...options.map((option) {
            final label = option['label'] as String;
            final isSelected = selectedDuration == label;
            return RadioListTile<String>(
              value: label,
              groupValue: selectedDuration,
              title: Text(label),
              activeColor: AppColors.primary,
              onChanged: (val) {
                if (val != null) onSelected(val);
              },
            );
          }),
          const SizedBox(height: 16),
        ],
      ),
    );
  }
}
