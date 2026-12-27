import 'package:flutter/cupertino.dart';

import '../../app/theme.dart';
import '../../core/widgets/app_sheet.dart';
import '../../core/widgets/squishy_button.dart';

/// Pick a time of day, in minutes after midnight. Null when the learner
/// closed the sheet instead.
Future<int?> showTimeSheet(BuildContext context, {required int minuteOfDay}) {
  const step = 5;
  var picked = minuteOfDay - minuteOfDay % step;

  return showAppSheet<int>(
    context,
    builder: (context) => Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text(
          'Remind me at',
          style: AppText.heading2,
          textAlign: TextAlign.center,
        ),
        const SizedBox(height: AppSpace.md),
        SizedBox(
          height: 200,
          child: CupertinoTheme(
            data: CupertinoThemeData(
              textTheme: CupertinoTextThemeData(
                dateTimePickerTextStyle: AppText.frenchSmall,
              ),
            ),
            child: CupertinoDatePicker(
              mode: CupertinoDatePickerMode.time,
              minuteInterval: step,
              use24hFormat: MediaQuery.alwaysUse24HourFormatOf(context),
              // Any day will do: only the time counts.
              initialDateTime: DateTime(2000, 1, 1, 0, picked),
              onDateTimeChanged: (time) =>
                  picked = time.hour * 60 + time.minute,
            ),
          ),
        ),
        const SizedBox(height: AppSpace.lg),
        SquishyButton(
          label: 'Set the time',
          onPressed: () => Navigator.pop(context, picked),
        ),
      ],
    ),
  );
}
