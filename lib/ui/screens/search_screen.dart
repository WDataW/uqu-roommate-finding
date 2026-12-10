import 'package:flutter/material.dart';
import 'package:roommateapp/models/branches.dart';
import 'package:roommateapp/ui/styles.dart';
import 'package:roommateapp/ui/widgets/app_page.dart';
import 'package:roommateapp/ui/widgets/fullwidth_button.dart';
import 'package:roommateapp/ui/widgets/gender_selector.dart';
import 'package:roommateapp/ui/widgets/secondary_text.dart';
import 'package:shared_preferences/shared_preferences.dart';

class SearchScreen extends StatefulWidget {
  const SearchScreen({super.key});

  @override
  State<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> {
  static const _key = 'lastSearch';
  final _prefs = SharedPreferencesAsync();
  String _gender = 'ذكور';

  @override
  void initState() {
    super.initState();
    _openLastSearch();
  }

  // skip the selection if the user already made one
  Future<void> _openLastSearch() async {
    final route = await _prefs.getString(_key);
    if (route == null || !mounted) return;

    final gender = Uri.parse(route).queryParameters['gender'];
    setState(() => _gender = gender == 'female' ? 'إناث' : 'ذكور');
    Navigator.pushNamed(context, route);
  }

  Future<void> _select(String route) async {
    await _prefs.setString(_key, route);
    if (mounted) Navigator.pushNamed(context, route);
  }

  @override
  Widget build(BuildContext context) {
    final prefix = _gender == 'ذكور' ? 'male' : 'female';

    return AppPage(
      headingText: 'البحث عن سكن',
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: mediumSpacing,
        children: [
          const SecondaryText(
            text: 'حدد الفئة وفرع الجامعة لعرض السكن المناسب لك',
          ),
          GenderSelector(
            selectedGender: _gender,
            onChanged: (g) => setState(() => _gender = g),
          ),
          for (final entry in branches[prefix]!.entries)
            FullWidthButton.secondary(
              text: entry.value,
              onTap: () => _select(
                '/listings/results?gender=$prefix&branch=${entry.key}',
              ),
            ),
        ],
      ),
    );
  }
}
