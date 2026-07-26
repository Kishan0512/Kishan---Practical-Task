import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:kishan_practical/Task_1/slide_model.dart';

void main() {
  runApp(MaterialApp(debugShowCheckedModeBanner: false, home: SlideShow()));
}

class SlideShow extends StatefulWidget {
  const SlideShow({super.key});

  @override
  State<SlideShow> createState() => _SlideShowState();
}

class _SlideShowState extends State<SlideShow>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;
  int totalscreen = 0;
  double _lastValue = 0;

  List<SlideData> screenData = [
    SlideData(
      color: Color(0xFF31C060),
      question: 'How much\nof my earnings\ndo I get to keep?',
      answerTitle: '100%.',
      answerBody: 'We charge zero\ncommission on\nyour sales.',
      showSkip: false,
    ),
    SlideData(
      color: Color(0xFF3284B6),
      question: 'Will I get paid\non time,\nand is it safe?',
      answerTitle: 'Always.',
      answerBody: 'Payments are\nsecure and\non-time,\nevery time.',
    ),
    SlideData(
      color: Color(0xFF944AB1),
      question: 'Can I reach more\ncustomers beyond\nmy area?',
      answerTitle: 'Yes!',
      answerBody: 'We deliver to\n20,000+ pin codes\nacross India.',
    ),
    SlideData(
      color: Color(0xFFDC7927),
      question: 'What if most of my\nsales happen offline?',
      answerTitle: 'No worries',
      answerBody: 'offline exposure is\npart of the plan.',
    ),
    SlideData(
      color: Color(0xFFDA3C3D),
      question: 'How do I minimize\nreturns and losses?',
      answerTitle: 'With us,',
      answerBody: 'you get fewer\nreturns and\nmore profit.',
    ),
  ];

  @override
  void initState() {
    super.initState();
    _controller =
        AnimationController(vsync: this, duration: Duration(milliseconds: 3800))
          ..addListener(_onTick)
          ..repeat();
  }

  void _onTick() {
    if (_controller.value < _lastValue) {
      setState(() => totalscreen++);
    }
    _lastValue = _controller.value;
  }

  double _fraction(Duration at, Duration length, double tMs) {
    final start = at.inMilliseconds.toDouble();
    final end = start + length.inMilliseconds;
    return ((tMs - start) / (end - start)).clamp(0.0, 1.0);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final int count = screenData.length;
    final int currentIndex = totalscreen % count;
    final int previousIndex = (totalscreen - 1) % count;
    final bool hasPrevious = totalscreen > 0;

    return Scaffold(
      backgroundColor: Colors.black,
      body: AnimatedBuilder(
        animation: _controller,
        builder: (context, _) {
          double tMs =
              _controller.value * Duration(milliseconds: 3800).inMilliseconds;
          double slideT = Curves.easeOut.transform(
            _fraction(Duration.zero, Duration(milliseconds: 300), tMs),
          );
          double questionT = Curves.easeOut.transform(
            _fraction(
              Duration(milliseconds: 800),
              Duration(milliseconds: 300),
              tMs,
            ),
          );
          double answerT = Curves.easeOut.transform(
            _fraction(
              Duration(milliseconds: 800),
              Duration(milliseconds: 300),
              tMs,
            ),
          );

          return Stack(
            children: [
              if (hasPrevious)
                _Slide(
                  data: screenData[previousIndex],
                  questionT: 1,
                  answerT: 1,
                ),
              Transform.translate(
                offset: Offset(
                  0,
                  MediaQuery.of(context).size.height * (1 - slideT),
                ),
                child: _Slide(
                  data: screenData[currentIndex],
                  questionT: questionT,
                  answerT: answerT,
                ),
              ),

              AnimatedPositioned(
                right: screenData[currentIndex].showSkip ? 10 : -100,
                top: 40,
                duration: Duration(milliseconds: 400),
                child: Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 18,
                    vertical: 10,
                  ),
                  decoration: BoxDecoration(
                    color: Colors.white.withOpacity(0.22),
                    borderRadius: BorderRadius.circular(22),
                  ),
                  child: const Text(
                    'SKIP',
                    style: TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.w700,
                      fontSize: 13,
                      letterSpacing: 1.2,
                    ),
                  ),
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}

class _Slide extends StatelessWidget {
  final SlideData data;
  final double questionT;
  final double answerT;

  const _Slide({
    required this.data,
    required this.questionT,
    required this.answerT,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      height: double.infinity,
      color: data.color,
      child: SafeArea(
        child: Stack(
          children: [
            AnimatedAlign(
              duration: Duration(milliseconds: questionT.toInt()),
              alignment: Alignment(-0.8, lerpDouble(0, -0.3, questionT)!),
              child: Text(
                data.question,
                style: TextStyle(
                  fontSize: lerpDouble(38, 32, questionT)!,
                  color: Color.lerp(Colors.white, Colors.black, questionT)!,
                  height: 1.28,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
            AnimatedAlign(
              duration: Duration(milliseconds: answerT.toInt()),
              alignment: Alignment(
                lerpDouble(0.9, -0.8, answerT)!,
                lerpDouble(0.6, 0.3, answerT)!,
              ),
              child: Opacity(
                opacity: lerpDouble(0, 1, answerT)!,
                child: Text.rich(
                  TextSpan(
                    children: [
                      TextSpan(
                        text: "${data.answerTitle}\n",
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 38,
                          height: 1.15,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                      TextSpan(
                        text: data.answerBody,
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 32,
                          height: 1.28,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
