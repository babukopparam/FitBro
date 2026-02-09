import 'package:flutter/material.dart';
import '../models/membership_plan.dart';
import '../models/visitor.dart';
import '../screens/membership_plan/membership_plan_list_screen.dart';
import '../screens/membership_plan/add_membership_plan_screen.dart';
import '../screens/membership_plan/view_membership_plan_screen.dart';
import '../screens/visitor/visitor_details_screen.dart';

class AppRoutes {
  static const String membershipPlanList = '/membership-plan';
  static const String addMembershipPlan = '/membership-plan/add';
  static const String editMembershipPlan = '/membership-plan/edit';
  static const String viewMembershipPlan = '/membership-plan/view';
  static const String visitorDetails = '/visitor/details';

  static Route<dynamic> generateRoute(RouteSettings settings) {
    switch (settings.name) {
      case membershipPlanList:
        return MaterialPageRoute(
          builder: (_) => const MembershipPlanListScreen(),
        );

      case addMembershipPlan:
        return MaterialPageRoute(
          builder: (_) => const AddMembershipPlanScreen(),
        );

      case editMembershipPlan:
        final plan = settings.arguments as MembershipPlan;
        return MaterialPageRoute(
          builder: (_) => AddMembershipPlanScreen(existingPlan: plan),
        );

      case viewMembershipPlan:
        final plan = settings.arguments as MembershipPlan;
        return MaterialPageRoute(
          builder: (_) => ViewMembershipPlanScreen(plan: plan),
        );

      case visitorDetails:
        final visitor = settings.arguments as Visitor;
        return MaterialPageRoute(
          builder: (_) => VisitorDetailsScreen(visitor: visitor),
        );

      default:
        return MaterialPageRoute(
          builder: (_) => const MembershipPlanListScreen(),
        );
    }
  }
}
