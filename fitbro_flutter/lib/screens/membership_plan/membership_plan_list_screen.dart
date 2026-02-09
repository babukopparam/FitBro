import 'package:flutter/material.dart';
import '../../models/membership_plan.dart';
import '../../theme/app_theme.dart';
import '../../widgets/app_bar_widget.dart';
import '../../widgets/bottom_nav_bar.dart';
import '../../widgets/status_badge.dart';

class MembershipPlanListScreen extends StatefulWidget {
  const MembershipPlanListScreen({super.key});

  @override
  State<MembershipPlanListScreen> createState() =>
      _MembershipPlanListScreenState();
}

class _MembershipPlanListScreenState extends State<MembershipPlanListScreen> {
  int _navIndex = 0;

  // Dummy data - replace with API integration later
  final List<MembershipPlan> _plans = [
    MembershipPlan(
      id: '1',
      name: 'Fit Lite',
      planType: 'Regular',
      price: 2999,
      duration: '30 Days',
      durationMonths: 1,
      description: 'Basic membership plan',
      isActive: true,
    ),
    MembershipPlan(
      id: '2',
      name: 'Fit Bro',
      planType: 'Regular',
      price: 5499,
      duration: '90 Days',
      durationMonths: 3,
      description: 'Premium membership plan',
      isActive: false,
    ),
  ];

  @override
  Widget build(BuildContext context) {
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
          // Header row
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Row(
                  children: [
                    Text(
                      'Membership Plan',
                      style: const TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    Text(
                      '(${_plans.length})',
                      style: const TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
                Row(
                  children: [
                    IconButton(
                      icon: const Icon(Icons.filter_list, size: 22),
                      onPressed: () {},
                    ),
                    ElevatedButton.icon(
                      onPressed: () {
                        Navigator.pushNamed(context, '/membership-plan/add');
                      },
                      icon: const Icon(Icons.add, size: 18),
                      label: const Text('Add'),
                      style: ElevatedButton.styleFrom(
                        minimumSize: const Size(0, 36),
                        padding: const EdgeInsets.symmetric(horizontal: 16),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          // Plan list
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.symmetric(vertical: 8),
              itemCount: _plans.length,
              itemBuilder: (context, index) {
                return _PlanCard(
                  plan: _plans[index],
                  onTap: () {
                    Navigator.pushNamed(
                      context,
                      '/membership-plan/view',
                      arguments: _plans[index],
                    );
                  },
                );
              },
            ),
          ),
        ],
      ),
      bottomNavigationBar: FitBroBottomNavBar(
        currentIndex: _navIndex,
        onTap: (index) => setState(() => _navIndex = index),
      ),
    );
  }
}

class _PlanCard extends StatelessWidget {
  final MembershipPlan plan;
  final VoidCallback onTap;

  const _PlanCard({required this.plan, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return Card(
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(12),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Text(
                          plan.name,
                          style: const TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        const SizedBox(width: 8),
                        StatusBadge(
                          label: plan.isActive ? 'Active' : 'In active',
                          isActive: plan.isActive,
                        ),
                      ],
                    ),
                    const SizedBox(height: 6),
                    Text(
                      'Duration: ${plan.duration}',
                      style: const TextStyle(
                        fontSize: 13,
                        color: AppColors.textSecondary,
                      ),
                    ),
                    Text(
                      'Price: ${plan.price.toStringAsFixed(0)}',
                      style: const TextStyle(
                        fontSize: 13,
                        color: AppColors.textSecondary,
                      ),
                    ),
                  ],
                ),
              ),
              const Icon(
                Icons.chevron_right,
                color: AppColors.grey400,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
