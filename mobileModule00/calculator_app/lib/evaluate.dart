import 'package:math_expressions/math_expressions.dart';

String evaluate(String expression) {
  try {
    final result = RealEvaluator().evaluate(GrammarParser().parse(expression));
    return result.isFinite ? '$result' : 'Error';
  } on FormatException {
    return 'Error';
  }
}
