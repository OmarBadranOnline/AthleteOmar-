import 'package:flutter/material.dart';
import 'package:widgetbook_annotation/widgetbook_annotation.dart' as widgetbook;
import '../dashboard/dashboard_screen.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

@widgetbook.UseCase(
  name: 'Default Premium View',
  type: DashboardScreen,
)
Widget buildDashboardScreenUseCase(BuildContext context) {
  return const ProviderScope(child: DashboardScreen());
}
