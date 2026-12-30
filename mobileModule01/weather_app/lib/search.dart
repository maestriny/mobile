import 'package:flutter/material.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

import 'widgets.dart';

class SearchAppBar extends StatelessWidget implements PreferredSizeWidget {
  const SearchAppBar({
    super.key,
    required this.controller,
    required this.onChanged,
    required this.onGeolocationPressed,
  });

  final TextEditingController controller;
  final ValueChanged<String> onChanged;
  final VoidCallback onGeolocationPressed;

  @override
  Size get preferredSize => const Size.fromHeight(72);

  @override
  Widget build(BuildContext context) {
    return AppBar(
      toolbarHeight: preferredSize.height,
      title: Panel(
        radius: 28,
        child: TextField(
          controller: controller,
          onChanged: onChanged,
          onTapOutside: (_) => FocusScope.of(context).unfocus(),
          textInputAction: TextInputAction.search,
          textAlignVertical: TextAlignVertical.center,
          decoration: InputDecoration(
            hintText: 'City, region or country',
            hintMaxLines: 1,
            prefixIcon: const Icon(LucideIcons.search),
            suffixIcon: Padding(
              padding: const EdgeInsets.all(4),
              child: IconButton.filled(
                onPressed: onGeolocationPressed,
                tooltip: 'Geolocation',
                color: Theme.of(context).colorScheme.onPrimary,
                // the arrow is heavier on its top right side
                icon: Transform.translate(
                  offset: const Offset(-0.5, 0.5),
                  child: const Icon(LucideIcons.navigation, size: 18),
                ),
              ),
            ),
            contentPadding: EdgeInsets.zero,
            border: InputBorder.none,
          ),
        ),
      ),
    );
  }
}
