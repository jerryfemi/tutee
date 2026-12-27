/// "tomorrow" or "in 3 days".
String inDaysText(int days) => days == 1 ? 'tomorrow' : 'in $days days';

String wordsText(int count) => count == 1 ? '1 word' : '$count words';
