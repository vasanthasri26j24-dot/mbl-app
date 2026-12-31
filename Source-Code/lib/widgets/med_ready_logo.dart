import 'package:material_ui/material_ui.dart';

class MedReadyLogo extends StatelessWidget {
  const MedReadyLogo({super.key, this.size = 96});

  final double size;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final radius = size * 0.28;

    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            colors.primary,
            colors.tertiary,
          ],
        ),
        borderRadius: BorderRadius.circular(radius),
        boxShadow: [
          BoxShadow(
            color: colors.primary.withValues(alpha: 0.28),
            blurRadius: size * 0.24,
            offset: Offset(0, size * 0.1),
          ),
        ],
      ),
      child: Stack(
        alignment: Alignment.center,
        children: [
          Icon(
            Icons.favorite_rounded,
            size: size * 0.56,
            color: colors.onPrimary.withValues(alpha: 0.22),
          ),
          Icon(
            Icons.add_rounded,
            size: size * 0.52,
            color: colors.onPrimary,
          ),
        ],
      ),
    );
  }
}
