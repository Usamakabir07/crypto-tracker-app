import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'cubit/language_cubit.dart';

class LanguageSwitcher extends StatelessWidget {
  const LanguageSwitcher({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<LanguageCubit, Locale>(
      builder:
          (context, locale) => IconButton(
            icon: Text(
              locale.languageCode == 'en' ? '🇺🇸' : '🇵🇰',
              style: const TextStyle(fontSize: 20),
            ),
            onPressed: () => context.read<LanguageCubit>().toggleLanguage(),
          ),
    );
  }
}
