import 'dart:io';

import 'package:flutter/material.dart';

import '../theme.dart';
import 'motion.dart';

class Art extends StatelessWidget {
  const Art(this.name, {super.key, this.width, this.height});

  final String name;
  final double? width;
  final double? height;

  @override
  Widget build(BuildContext context) => ExcludeSemantics(
    child: Image.asset(
      'assets/images/$name.png',
      width: width,
      height: height,
      filterQuality: FilterQuality.medium,
    ),
  );
}

/// Blush background with the leaves and hills used on every screen.
class Backdrop extends StatelessWidget {
  const Backdrop({super.key, this.quiet = false, required this.child});

  /// Smaller, fainter top leaves, for screens with text at the top.
  final bool quiet;

  final Widget child;

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.sizeOf(context).width.clamp(0.0, 480.0);
    final top = MediaQuery.paddingOf(context).top;
    return ColoredBox(
      color: AppColors.background,
      child: Stack(
        fit: StackFit.expand,
        children: [
          Positioned(
            left: 0,
            top: top + 4,
            child: Opacity(
              opacity: quiet ? .45 : 1,
              child: Art('leaf_top_left', width: width * (quiet ? .15 : .21)),
            ),
          ),
          Positioned(
            right: 0,
            top: top + 12,
            child: Opacity(
              opacity: quiet ? .45 : 1,
              child: Art('leaf_top_right', width: width * (quiet ? .13 : .17)),
            ),
          ),
          Positioned(
            left: 0,
            bottom: 0,
            child: Art('hill_left', width: width * .52),
          ),
          Positioned(
            right: 0,
            bottom: 0,
            child: Art('hill_right', width: width * .52),
          ),
          Positioned(
            left: 0,
            bottom: 40,
            child: Art('leaf_bottom_left', width: width * .19),
          ),
          child,
        ],
      ),
    );
  }
}

/// A pushed screen: backdrop, safe area, header and scrolling content.
class SubPage extends StatelessWidget {
  const SubPage({
    super.key,
    required this.title,
    this.subtitle,
    required this.children,
  });

  final String title;
  final String? subtitle;
  final List<Widget> children;

  @override
  Widget build(BuildContext context) => Backdrop(
    quiet: true,
    child: Scaffold(
      body: PageBody(
        title: title,
        subtitle: subtitle,
        onBack: () => Navigator.of(context).pop(),
        children: children,
      ),
    ),
  );
}

class PageBody extends StatelessWidget {
  const PageBody({
    super.key,
    required this.title,
    this.subtitle,
    required this.onBack,
    required this.children,
  });

  final String title;
  final String? subtitle;
  final VoidCallback onBack;
  final List<Widget> children;

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;
    return SafeArea(
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 560),
          child: StaggeredList(
            padding: const EdgeInsets.fromLTRB(20, 4, 20, 28),
            children: [
              Row(
                children: [
                  IconButton(
                    onPressed: onBack,
                    tooltip: 'Back',
                    color: AppColors.navy,
                    icon: const Icon(Icons.arrow_back_ios_new_rounded),
                  ),
                  Expanded(
                    child: Text(
                      title,
                      textAlign: TextAlign.center,
                      style: text.headlineMedium?.copyWith(fontSize: 23),
                    ),
                  ),
                  const SizedBox(width: 48),
                ],
              ),
              if (subtitle != null)
                Text(
                  subtitle!,
                  textAlign: TextAlign.center,
                  style: text.bodyMedium,
                ),
              const SizedBox(height: 22),
              ...children,
            ],
          ),
        ),
      ),
    );
  }
}

/// Rounded, tappable card used for lists and dashboard tiles.
class SoftCard extends StatefulWidget {
  const SoftCard({
    super.key,
    required this.child,
    this.color = AppColors.cream,
    this.borderColor = const Color(0x22005B66),
    this.onTap,
    this.padding = const EdgeInsets.all(14),
  });

  final Widget child;
  final Color color;
  final Color borderColor;
  final VoidCallback? onTap;
  final EdgeInsets padding;

  @override
  State<SoftCard> createState() => _SoftCardState();
}

class _SoftCardState extends State<SoftCard> {
  bool _pressed = false;

  @override
  Widget build(BuildContext context) => AnimatedScale(
    scale: _pressed ? .97 : 1,
    duration: const Duration(milliseconds: 160),
    curve: Curves.easeOut,
    child: Material(
      color: widget.color,
      clipBehavior: Clip.antiAlias,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
        side: BorderSide(color: widget.borderColor),
      ),
      child: InkWell(
        onTap: widget.onTap,
        onHighlightChanged: (pressed) => setState(() => _pressed = pressed),
        child: Padding(padding: widget.padding, child: widget.child),
      ),
    ),
  );
}

/// Icon in a tinted circle. With a [heroTag] it flies between screens.
class RoundIcon extends StatelessWidget {
  const RoundIcon({
    super.key,
    required this.icon,
    required this.color,
    required this.tint,
    this.size = 54,
    this.heroTag,
  });

  final IconData icon;
  final Color color;
  final Color tint;
  final double size;
  final String? heroTag;

  @override
  Widget build(BuildContext context) {
    final circle = SizedBox.square(
      dimension: size,
      child: FittedBox(
        child: CircleAvatar(
          radius: 27,
          backgroundColor: tint,
          child: Icon(icon, color: color, size: 30),
        ),
      ),
    );
    return heroTag == null ? circle : Hero(tag: heroTag!, child: circle);
  }
}

class ListCard extends StatelessWidget {
  const ListCard({
    super.key,
    required this.icon,
    required this.iconColor,
    required this.tint,
    required this.title,
    required this.subtitle,
    this.label,
    this.color = AppColors.cream,
    this.done = false,
    this.locked = false,
    this.heroTag,
    required this.onTap,
  });

  final IconData icon;
  final Color iconColor;
  final Color tint;
  final String title;
  final String subtitle;

  /// Small text above the title.
  final String? label;
  final Color color;
  final bool done;

  /// Faded with a padlock. [onTap] still runs, so it can say why.
  final bool locked;
  final String? heroTag;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;
    final card = Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: SoftCard(
        color: color,
        borderColor: tint,
        onTap: onTap,
        child: Row(
          children: [
            RoundIcon(
              icon: icon,
              color: iconColor,
              tint: tint,
              heroTag: heroTag,
            ),
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  if (label != null)
                    Text(
                      label!,
                      style: text.bodySmall?.copyWith(
                        color: iconColor,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                  Text(
                    title,
                    style: text.titleMedium?.copyWith(color: AppColors.navy),
                  ),
                  const SizedBox(height: 2),
                  Text(subtitle, style: text.bodySmall),
                ],
              ),
            ),
            const SizedBox(width: 8),
            AnimatedSwitcher(
              duration: const Duration(milliseconds: 450),
              transitionBuilder: popIn,
              child: done
                  ? const Icon(
                      Icons.check_circle,
                      key: ValueKey('done'),
                      color: AppColors.green,
                      semanticLabel: 'Done',
                    )
                  : locked
                  ? const Icon(
                      Icons.lock_rounded,
                      key: ValueKey('locked'),
                      color: AppColors.navy,
                      semanticLabel: 'Locked',
                    )
                  : const Icon(
                      Icons.chevron_right_rounded,
                      key: ValueKey('open'),
                      color: AppColors.navy,
                    ),
            ),
          ],
        ),
      ),
    );
    return locked ? Opacity(opacity: .6, child: card) : card;
  }
}

class ProfileAvatar extends StatelessWidget {
  const ProfileAvatar({super.key, required this.path, this.radius = 56});

  final String? path;
  final double radius;

  @override
  Widget build(BuildContext context) {
    final placeholder = Icon(
      Icons.person_rounded,
      size: radius * 1.2,
      color: AppColors.purple,
    );
    return Container(
      width: radius * 2,
      height: radius * 2,
      clipBehavior: Clip.antiAlias,
      decoration: const BoxDecoration(
        shape: BoxShape.circle,
        color: AppColors.lilac,
      ),
      foregroundDecoration: BoxDecoration(
        shape: BoxShape.circle,
        border: Border.all(color: Colors.white, width: radius * .07),
      ),
      child: path == null
          ? placeholder
          : Image.file(
              File(path!),
              fit: BoxFit.cover,
              semanticLabel: 'Profile photo',
              errorBuilder: (_, _, _) => placeholder,
            ),
    );
  }
}
