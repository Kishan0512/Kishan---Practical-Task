import 'dart:ui';

class SlideData {
  final Color color;
  final String question;
  final String answerTitle;
  final String answerBody;
  final bool showSkip;

  const SlideData({
    required this.color,
    required this.question,
    required this.answerTitle,
    required this.answerBody,
    this.showSkip = true,
  });
}