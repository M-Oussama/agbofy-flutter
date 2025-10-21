import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:vector_math/vector_math_64.dart' as vct;

import 'circular_indicator_pager.dart';

class PreviewImageScreen extends StatefulWidget {
  final List<String> files;

  const PreviewImageScreen({Key? key, required this.files}) : super(key: key);

  @override
  State<PreviewImageScreen> createState() => _PreviewImageScreenState();
}

class _PreviewImageScreenState extends State<PreviewImageScreen> {
  double _scale = 1.0;
  double _previousScale = 1;
  bool _loading = false;

  int currentSliderValue = 0;

  var _sliderController = PageController(initialPage: 0);

  void getChangedPageAndMoveBar(int page) {
    currentSliderValue = page;
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    Size size = MediaQuery.of(context).size;
    return Scaffold(
        backgroundColor: Colors.transparent,
        appBar: AppBar(
          foregroundColor: Colors.white,
          titleTextStyle: const TextStyle(
            color: Colors.white,
          ),
          iconTheme: IconTheme.of(context).copyWith(
            color: Colors.white,
          ),
          backgroundColor: Colors.transparent,
        ),
        body: Stack(
          children: [
            Positioned(
              left: 0,
              right: 0,
              top: 0,
              bottom: 0,
              child: PageView.builder(
                controller: _sliderController,
                itemCount: widget.files.length,
                onPageChanged: (int page) {
                  getChangedPageAndMoveBar(page);
                },
                itemBuilder: (c, i) {
                  return GestureDetector(
                    onScaleStart: (ScaleStartDetails details) {
                      // Does this need to go into setState, too?
                      // We are only saving the scale from before the zooming started
                      // for later - this does not affect the rendering...
                      _previousScale = _scale;
                    },
                    onScaleUpdate: (ScaleUpdateDetails details) {
                      setState(() => _scale = _previousScale * details.scale);
                    },
                    onScaleEnd: (ScaleEndDetails details) {
                      // See comment above
                      _previousScale = 1;
                    },
                    child: Transform(
                      transform: Matrix4.diagonal3(
                          vct.Vector3(_scale, _scale, _scale)),
                      alignment: FractionalOffset.center,
                      child: CachedNetworkImage(
                        imageUrl: widget.files[i],
                        fit: BoxFit.fitWidth,
                      ),
                    ),
                  );
                },
              ),
            ),
            Positioned(
              bottom: 80,
              right: 0,
              left: 0,
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                mainAxisAlignment: MainAxisAlignment.center,
                children: <Widget>[
                  Expanded(
                    child: Container(
                      height: 40,
                      padding: const EdgeInsets.all(15),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: <Widget>[
                          for (int i = 0; i < widget.files.length; i++)
                            if (i == currentSliderValue) ...[
                              CircleIndicatorBar(true,
                                  indicatorColor: Colors.white)
                            ] else
                              CircleIndicatorBar(false,
                                  indicatorColor: Colors.white),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const Positioned(
              bottom: 20,
              left: 10,
              right: 10,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [],
              ),
            )
          ],
        ));
  }
}
