import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../domain/practice/practice_book.dart';
import '../../domain/practice/practice_theme.dart';
import 'topic_sheet.dart';

/// Starts practising [theme]. Topics ask which one first.
Future<void> openPractice(
  BuildContext context,
  PracticeBook book,
  PracticeTheme theme,
) async {
  if (theme != PracticeTheme.topic) {
    await context.push(practicePath(theme));
    return;
  }
  final topic = await showTopicSheet(context, book.topics);
  if (topic == null || !context.mounted) return;
  await context.push(practicePath(theme, topic: topic));
}

/// Where the router opens it, such as "/practice/topic?name=Greetings".
String practicePath(PracticeTheme theme, {String? topic}) => Uri(
  path: '/practice/${theme.name}',
  queryParameters: topic == null ? null : {'name': topic},
).toString();
