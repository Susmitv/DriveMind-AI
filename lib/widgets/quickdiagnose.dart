
import 'package:flutter/material.dart';


class QuickDiagnostics extends StatelessWidget {
  const QuickDiagnostics({super.key});
  void _showFeatureMessage(
    BuildContext context,
    String feature,
  ) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('$feature selected'),
      ),
    );
  }
  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Quick Diagnostics',
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.w700,
          ),
        ),
        const SizedBox(height: 14),

        LayoutBuilder(
          builder: (context, constraints) {
            final columns =
                constraints.maxWidth < 340 ? 1 : 2;

            return GridView.count(
              crossAxisCount: columns,
              shrinkWrap: true,
              physics:
                  const NeverScrollableScrollPhysics(),
              crossAxisSpacing: 12,
              mainAxisSpacing: 12,
              childAspectRatio:
                  columns == 1 ? 2.2 : 1.15,
              children: [
                _DiagnosticCard(
                  icon: Icons.camera_alt_outlined,
                  title: 'Diagnose from Image',
                  subtitle: 'Scan visible issues',
                  onTap: () => _showFeatureMessage(
                    context,
                    'Image Diagnosis',
                  ),
                ),
                _DiagnosticCard(
                  icon: Icons.menu_book_outlined,
                  title: 'Vehicle Manual',
                  subtitle: 'Offline documentation',
                  onTap: () => _showFeatureMessage(
                    context,
                    'Vehicle Manual',
                  ),
                ),
                _DiagnosticCard(
                  icon: Icons.calendar_month_outlined,
                  title: 'Maintenance Planner',
                  subtitle: 'Track your repairs',
                  onTap: () => _showFeatureMessage(
                    context,
                    'Maintenance Planner',
                  ),
                ),
                _DiagnosticCard(
                  icon: Icons.monitor_heart_outlined,
                  title: 'Vehicle Health',
                  subtitle: 'View health insights',
                  onTap: () => _showFeatureMessage(
                    context,
                    'Vehicle Health',
                  ),
                ),
              ],
            );
          },
        ),
      ],
    );
  }
}


class _DiagnosticCard extends StatelessWidget {
  final IconData icon;
  final String title;
  final String subtitle;
  final VoidCallback? onTap;

  const _DiagnosticCard({
    required this.icon,
    required this.title,
    required this.subtitle,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 0,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(14),
        side: BorderSide(
          color: Colors.grey.shade200,
        ),
      ),
      child: InkWell(
        borderRadius: BorderRadius.circular(14),
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(14),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Icon(
                icon,
                size: 28,
                color: Colors.teal,
              ),

              const Spacer(),

              Text(
                title,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.w700,
                ),
              ),

              const SizedBox(height: 5),

              Text(
                subtitle,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(
                  fontSize: 11,
                  color: Colors.grey.shade600,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
