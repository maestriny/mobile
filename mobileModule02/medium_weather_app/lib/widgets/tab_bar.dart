import 'package:flutter/material.dart';

import 'panel.dart';

typedef TabLabel = ({String label, IconData icon});

class FloatingTabBar extends StatelessWidget {
  const FloatingTabBar({super.key, required this.tabs, required this.onTap});

  static const _maxWidth = 400.0;
  static const _radius = 28.0;

  final List<TabLabel> tabs;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return BottomAppBar(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: _maxWidth),
          child: Glass(
            radius: _radius,
            child: Panel(
              radius: _radius,
              child: TabBar(
                padding: const EdgeInsets.all(4),
                indicatorSize: TabBarIndicatorSize.tab,
                indicatorWeight: 0,
                indicator: ShapeDecoration(
                  color: Theme.of(
                    context,
                  ).colorScheme.primary.withValues(alpha: 0.12),
                  shape: const StadiumBorder(),
                ),
                textScaler: MediaQuery.textScalerOf(
                  context,
                ).clamp(maxScaleFactor: 1.2),
                onTap: (_) => onTap(),
                tabs: [
                  for (final tab in tabs)
                    Tab(
                      height: 48,
                      child: Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 8),
                        child: FittedBox(
                          fit: BoxFit.scaleDown,
                          child: Row(
                            spacing: 6,
                            children: [
                              Icon(tab.icon, size: 20),
                              Text(
                                tab.label,
                                style: const TextStyle(fontSize: 13),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
