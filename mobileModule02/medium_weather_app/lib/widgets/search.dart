import 'package:flutter/material.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

import '../data/models.dart';
import 'panel.dart';

class SearchAppBar extends StatelessWidget implements PreferredSizeWidget {
  const SearchAppBar({
    super.key,
    required this.controller,
    required this.isLoading,
    required this.onChanged,
    required this.onSubmitted,
    required this.onGeolocationPressed,
  });

  static const _maxQueryLength = 100;
  static const _barHeight = 72.0;
  static const _progressHeight = 4.0;

  final TextEditingController controller;
  final bool isLoading;
  final ValueChanged<String> onChanged;
  final ValueChanged<String> onSubmitted;
  final VoidCallback onGeolocationPressed;

  @override
  Size get preferredSize => const Size.fromHeight(_barHeight + _progressHeight);

  @override
  Widget build(BuildContext context) {
    return AppBar(
      toolbarHeight: _barHeight,
      title: Panel(
        radius: 28,
        child: TextField(
          controller: controller,
          onChanged: onChanged,
          onSubmitted: onSubmitted,
          onTapOutside: (_) => FocusScope.of(context).unfocus(),
          textInputAction: TextInputAction.search,
          // the keyboard would change Milan into Milano
          autocorrect: false,
          enableSuggestions: false,
          textAlignVertical: TextAlignVertical.center,
          maxLength: _maxQueryLength,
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
            counterText: '',
            contentPadding: EdgeInsets.zero,
            border: InputBorder.none,
          ),
        ),
      ),
      bottom: PreferredSize(
        preferredSize: const Size.fromHeight(_progressHeight),
        child: isLoading
            ? const LinearProgressIndicator(minHeight: _progressHeight)
            : const SizedBox(height: _progressHeight),
      ),
    );
  }
}

class SuggestionList extends StatelessWidget {
  const SuggestionList({
    super.key,
    required this.places,
    required this.onSelected,
  });

  final List<Place> places;
  final ValueChanged<Place> onSelected;

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Align(
        alignment: Alignment.topCenter,
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Panel(
            child: Column(
              children: [
                for (final place in places)
                  ListTile(
                    title: Text(
                      place.name,
                      style: const TextStyle(fontWeight: FontWeight.w800),
                    ),
                    subtitle: Text(place.details),
                    onTap: () => onSelected(place),
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
