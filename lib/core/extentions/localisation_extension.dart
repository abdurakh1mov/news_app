import 'package:flutter/material.dart';
import 'package:news_app/shared/l10n/generated/l10n.dart';

extension LocalizationExtension on BuildContext {
  S get tr => S.of(this);
}
