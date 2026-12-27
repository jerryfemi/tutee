import 'package:flutter/widgets.dart';
import 'package:flutter_hooks/flutter_hooks.dart';

import '../../../../core/services/speech_checker.dart';
import '../../../../data/models/speech_check.dart';
import 'use_recorder.dart';

/// Has a take checked. `isChecking` while waiting; no result when there is no
/// checker or it failed.
({SpeechCheck? result, bool isChecking}) useSpeechCheck(
  SpeechChecker? checker,
  Take? take,
  String french,
) {
  final request = useMemoized(
    () => take == null
        ? null
        : checker?.check(recording: take.path, french: french),
    [checker, take],
  );
  final answer = useFuture(request, preserveState: false);
  return (
    result: answer.data,
    isChecking: answer.connectionState == ConnectionState.waiting,
  );
}
