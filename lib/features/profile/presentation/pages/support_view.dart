import 'package:animated_snack_bar/animated_snack_bar.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';
import '../../../../core/config/app_config.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/widgets/app_toast.dart';
import '../../../ai_chat/presentation/pages/ai_chat_screen.dart';

class SupportScreen extends StatelessWidget {
  const SupportScreen({super.key});

  Future<void> _launchEmail(BuildContext context) async {
    final uri = Uri(
      scheme: 'mailto',
      path: AppConfig.supportEmail,
      queryParameters: {'subject': 'Velora App Support'},
    );
    final launched = await launchUrl(uri);
    if (!launched && context.mounted) {
      showSnackBar(
        msg: 'support.email_launch_error'.tr(context: context),
        type: AnimatedSnackBarType.error,
        context: context,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final faqs = [
      ('support.faq_1_q'.tr(context: context), 'support.faq_1_a'.tr(context: context)),
      ('support.faq_2_q'.tr(context: context), 'support.faq_2_a'.tr(context: context)),
      ('support.faq_3_q'.tr(context: context), 'support.faq_3_a'.tr(context: context)),
    ];

    return Scaffold(
      appBar: AppBar(title: Text('support.contact_help_title'.tr(context: context))),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Text(
            'support.contact_us'.tr(context: context),
            style: Theme.of(
              context,
            ).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 10),
          Card(
            child: ListTile(
              leading: const Icon(
                Icons.email_outlined,
                color: AppColors.primaryColor,
              ),
              title: Text('support.email_support'.tr(context: context)),
              subtitle: Text('support.email_subtitle'.tr(context: context)),
              trailing: const Icon(Icons.open_in_new, size: 18),
              onTap: () => _launchEmail(context),
            ),
          ),
          const SizedBox(height: 8),
          Card(
            child: ListTile(
              leading: const Icon(
                Icons.support_agent,
                color: AppColors.primaryColor,
              ),
              title: Text('support.chat_with_ai'.tr(context: context)),
              trailing: const Icon(Icons.arrow_forward_ios, size: 16),
              onTap: () {
                Navigator.of(context).push(
                  MaterialPageRoute(builder: (_) => const AiChatScreen()),
                );
              },
            ),
          ),
          const SizedBox(height: 24),
          Text(
            'support.faq_title'.tr(context: context),
            style: Theme.of(
              context,
            ).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 10),
          ...faqs.map(
            (faq) => Card(
              margin: const EdgeInsets.only(bottom: 10),
              child: ExpansionTile(
                title: Text(
                  faq.$1,
                  style: const TextStyle(fontWeight: FontWeight.w600),
                ),
                children: [
                  Padding(
                    padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
                    child: Text(faq.$2),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
