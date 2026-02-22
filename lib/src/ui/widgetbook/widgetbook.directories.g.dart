// dart format width=80
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_import, prefer_relative_imports, directives_ordering

// GENERATED CODE - DO NOT MODIFY BY HAND

// **************************************************************************
// AppGenerator
// **************************************************************************

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:antigravity/src/ui/dashboard/dashboard_widgetbook.dart'
    as _antigravity_src_ui_dashboard_dashboard_widgetbook;
import 'package:widgetbook/widgetbook.dart' as _widgetbook;

final directories = <_widgetbook.WidgetbookNode>[
  _widgetbook.WidgetbookFolder(
    name: 'ui',
    children: [
      _widgetbook.WidgetbookFolder(
        name: 'dashboard',
        children: [
          _widgetbook.WidgetbookComponent(
            name: 'DashboardScreen',
            useCases: [
              _widgetbook.WidgetbookUseCase(
                name: 'Default Premium View',
                builder: _antigravity_src_ui_dashboard_dashboard_widgetbook
                    .buildDashboardScreenUseCase,
              ),
            ],
          ),
        ],
      ),
    ],
  ),
];
