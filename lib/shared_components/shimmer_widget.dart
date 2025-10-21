import 'package:flutter/animation.dart';
import 'package:flutter/material.dart';

class ShimmerWidget extends StatefulWidget {

 final Widget form;

  const ShimmerWidget(this.form, {super.key});

  @override
  State<ShimmerWidget> createState() => _ShimmerWidgetState();
}

class _ShimmerWidgetState extends State<ShimmerWidget>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _gradientPosition;

  @override
  void initState() {
    super.initState();
    _controller =
        AnimationController(vsync: this, duration: Duration(milliseconds: 1500))
          ..repeat(reverse: true);
    _gradientPosition = Tween<double>(begin: -3, end: 10).animate(_controller);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Material(
      child: AnimatedBuilder(
        animation: _gradientPosition,
        builder: (context, child) {
          return Container(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment(_gradientPosition.value, 0),
                end: Alignment(-1, 0),
                colors: [Colors.grey.shade300, Colors.grey.shade100, Colors.grey.shade300],
              ),
            ),
            child: widget.form,
          );
        },
      ),
    );
  }
}
