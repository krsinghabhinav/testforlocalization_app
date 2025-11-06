import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:provider/provider.dart';
// import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:testforlocalization_app/controller/language_change_Controller.dart';
import 'l10n/app_localizations.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(AppLocalizations.of(context)!.appTitle)),
      body: Padding(
        padding: EdgeInsets.all(16.0),
        child: Column(
          children: [
            Text(
              AppLocalizations.of(context)!.hello,
              style: TextStyle(fontSize: 24),
            ),
            SizedBox(height: 16),

            ElevatedButton(
              onPressed: () {},
              child: Text(AppLocalizations.of(context)!.settings),
            ),
            SizedBox(height: 16),
            ElevatedButton(
              onPressed: () {},
              child: Text(AppLocalizations.of(context)!.change_language),
            ),
            SizedBox(height: 16),
            ElevatedButton(
              onPressed: () {},
              child: Text(AppLocalizations.of(context)!.logout),
            ),

            Consumer<LanguageChangeController>(
              builder: (context, value, child) {
                return Row(
                  children: [
                    ElevatedButton(
                      onPressed: () {
                        value.changeLanguage(Locale("en"));
                      },
                      child: Text("English"),
                    ),
                    ElevatedButton(
                      onPressed: () {
                        value.changeLanguage(Locale("hi"));
                      },
                      child: Text("Hindi"),
                    ),
                  ],
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}
