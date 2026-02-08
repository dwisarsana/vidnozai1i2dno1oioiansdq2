import 'package:flutter/material.dart';
import '../theme/app_colors.dart';
import '../theme/app_radius.dart';

class ResultComparisonSlider extends StatefulWidget {
  final Widget beforeImage;
  final Widget afterImage;
  final bool isVertical;

  const ResultComparisonSlider({
    Key? key,
    required this.beforeImage,
    required this.afterImage,
    this.isVertical = false,
  }) : super(key: key);

  @override
  State<ResultComparisonSlider> createState() => _ResultComparisonSliderState();
}

class _ResultComparisonSliderState extends State<ResultComparisonSlider> {
  double _sliderValue = 0.5;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final width = constraints.maxWidth;
        final height = constraints.maxHeight;

        return Stack(
          children: [
            // Base layer (After image - full size)
            SizedBox(
              width: width,
              height: height,
              child: widget.afterImage,
            ),

            // Overlay layer (Before image - clipped)
            ClipRect(
              child: Align(
                alignment: Alignment.centerLeft,
                widthFactor: _sliderValue,
                child: SizedBox(
                  width: width,
                  height: height,
                  child: widget.beforeImage,
                ),
              ),
            ),

            // Slider handle
            Positioned(
              left: width * _sliderValue - 1.5, // Center the 3px line
              top: 0,
              bottom: 0,
              child: GestureDetector(
                onHorizontalDragUpdate: (details) {
                  setState(() {
                    _sliderValue = (_sliderValue + details.delta.dx / width).clamp(0.0, 1.0);
                  });
                },
                child: Container(
                  width: 30, // Hit area
                  color: Colors.transparent,
                  child: Center(
                    child: Container(
                      width: 3,
                      color: Colors.white,
                      child: Center(
                        child: Container(
                          width: 24,
                          height: 24,
                          decoration: const BoxDecoration(
                            color: Colors.white,
                            shape: BoxShape.circle,
                            boxShadow: [
                              BoxShadow(color: Colors.black26, blurRadius: 4),
                            ],
                          ),
                          child: const Icon(Icons.compare_arrows, size: 16, color: AppColors.primary),
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ),

            // Labels (optional)
            Positioned(
              top: 16,
              left: 16,
              child: _buildLabel('Original'),
            ),
            Positioned(
              top: 16,
              right: 16,
              child: _buildLabel('Generated'),
            ),
          ],
        );
      },
    );
  }

  Widget _buildLabel(String text) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: Colors.black54,
        borderRadius: AppRadius.bsm,
      ),
      child: Text(
        text,
        style: const TextStyle(color: Colors.white, fontSize: 10, fontWeight: FontWeight.bold),
      ),
    );
  }
}
