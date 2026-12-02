import 'package:flutter/material.dart';
import '../../core/theme/app_theme.dart';

class MPCard extends StatelessWidget {
  final Widget child;
  final EdgeInsets padding;
  final Color? color;
  final VoidCallback? onTap;
  const MPCard({
    super.key, required this.child,
    this.padding = const EdgeInsets.all(16),
    this.color, this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Material(
      color: color ?? Colors.white,
      borderRadius: BorderRadius.circular(22),
      child: InkWell(
        borderRadius: BorderRadius.circular(22),
        onTap: onTap,
        child: Container(
          padding: padding,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(22),
            border: Border.all(color: MP.line.withOpacity(.8)),
            boxShadow: [
              BoxShadow(
                color: const Color(0xFF37216D).withOpacity(.045),
                blurRadius: 22, offset: const Offset(0, 8),
              ),
            ],
          ),
          child: child,
        ),
      ),
    );
  }
}

class SectionTitle extends StatelessWidget {
  final String title;
  final String? action;
  final VoidCallback? onAction;
  const SectionTitle(this.title, {super.key, this.action, this.onAction});

  @override
  Widget build(BuildContext context) => Row(
    children: [
      Expanded(child: Text(title, style: const TextStyle(
        fontSize: 16, fontWeight: FontWeight.w700, color: MP.ink,
      ))),
      if (action != null)
        TextButton(onPressed: onAction, child: Text(action!,
          style: const TextStyle(color: MP.purple, fontWeight: FontWeight.w600))),
    ],
  );
}

class PrimaryButton extends StatelessWidget {
  final String label;
  final VoidCallback? onPressed;
  final IconData? icon;
  const PrimaryButton({super.key, required this.label, this.onPressed, this.icon});

  @override
  Widget build(BuildContext context) => SizedBox(
    height: 54, width: double.infinity,
    child: FilledButton.icon(
      onPressed: onPressed,
      icon: Icon(icon ?? Icons.arrow_forward_rounded, size: 18),
      label: Text(label, style: const TextStyle(fontWeight: FontWeight.w700)),
      style: FilledButton.styleFrom(
        backgroundColor: MP.purple,
        foregroundColor: Colors.white,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(17)),
      ),
    ),
  );
}

class Pill extends StatelessWidget {
  final String text;
  final Color color;
  const Pill(this.text, {super.key, this.color = MP.lavender});
  @override
  Widget build(BuildContext context) => Container(
    padding: const EdgeInsets.symmetric(horizontal: 11, vertical: 6),
    decoration: BoxDecoration(color: color, borderRadius: BorderRadius.circular(30)),
    child: Text(text, style: TextStyle(
      color: color == MP.green ? const Color(0xFF087A3B) : MP.purple,
      fontSize: 11, fontWeight: FontWeight.w700,
    )),
  );
}

class MetricTile extends StatelessWidget {
  final String title, value, subtitle;
  final IconData icon;
  final Color tint;
  const MetricTile({
    super.key, required this.title, required this.value,
    required this.subtitle, required this.icon, this.tint = MP.lavender,
  });
  @override
  Widget build(BuildContext context) => MPCard(
    padding: const EdgeInsets.all(14),
    child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      Container(width: 36, height: 36,
        decoration: BoxDecoration(color: tint, borderRadius: BorderRadius.circular(12)),
        child: Icon(icon, color: MP.purple, size: 19)),
      const SizedBox(height: 12),
      Text(value, style: const TextStyle(fontSize: 22, fontWeight: FontWeight.w800)),
      Text(title, style: const TextStyle(fontSize: 11, color: MP.muted)),
      const SizedBox(height: 4),
      Text(subtitle, style: const TextStyle(fontSize: 10, color: MP.green, fontWeight: FontWeight.w600)),
    ]),
  );
}
