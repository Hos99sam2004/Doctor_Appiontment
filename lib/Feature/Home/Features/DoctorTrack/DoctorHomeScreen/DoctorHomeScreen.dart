import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:hossam_templete_for_apps/Core/Routes/Routes.dart';
import 'package:hossam_templete_for_apps/Core/Services/Prefs.dart';
import 'package:hossam_templete_for_apps/Core/Services/service_locator.dart';
import 'package:hossam_templete_for_apps/generated/l10n.dart';

class Doctorhomescreen extends StatelessWidget {
  const Doctorhomescreen({super.key});

  @override
  Widget build(BuildContext context) {
    final s = S.of(context);
    return Scaffold(
      appBar: AppBar(title: Text('Doctor Home Screen')),
      body: Column(
        children: [
          const Center(child: Text('Doctor Home Screen')),
          ElevatedButton(
            onPressed: () {
              sl<Prefs>().setString("auth_token", "");
              sl<Prefs>().setString("role", "");
              sl<Prefs>().setBool("showOnboarding", false);
              sl<Prefs>().setBool("completed_profile", false);
              sl<Prefs>().setBool("Doctor_status_under_review", true);
              context.go(Routes.splash);
            },
            child: Text(s.goBack),
          ),
        ],
      ),
    );
  }
}
