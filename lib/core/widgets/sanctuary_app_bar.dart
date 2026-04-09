import 'package:flutter/material.dart';
import '../theme/sanctuary_colors.dart';

class SanctuaryAppBar extends StatelessWidget implements PreferredSizeWidget {
  final String title;
  final Widget? leading;
  final List<Widget>? actions;
  final bool showProfile;

  const SanctuaryAppBar({
    super.key,
    required this.title,
    this.leading,
    this.actions,
    this.showProfile = true,
  });

  @override
  Widget build(BuildContext context) {
    return AppBar(
      title: Text(title, style: Theme.of(context).textTheme.headlineSmall),
      leading: leading,
      actions: [
        if (actions != null) ...actions!,
        if (showProfile)
          Padding(
            padding: const EdgeInsets.only(right: 16.0),
            child: CircleAvatar(
              radius: 18,
              backgroundColor: SanctuaryColors.surfaceContainerHigh,
              child: const Icon(
                Icons.person_outline,
                size: 20,
                color: SanctuaryColors.onSurface,
              ),
            ),
          ),
      ],
      backgroundColor: Colors.transparent,
      surfaceTintColor: Colors.transparent,
      elevation: 0,
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight + 16.0);
}
