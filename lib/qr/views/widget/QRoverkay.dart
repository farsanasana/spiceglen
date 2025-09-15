import 'package:flutter/material.dart';

class QRScannerOverlay extends StatelessWidget {
  final Color borderColor;
  final double cutOutSize;
  final double borderWidth;
  final double borderRadius;
  final Color overlayColor;

  const QRScannerOverlay({
    Key? key,
    this.borderColor = Colors.green,
    required this.cutOutSize,
    this.borderWidth = 4.0,
    this.borderRadius = 12.0,
    this.overlayColor = const Color.fromRGBO(0, 0, 0, 0.5),
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        // Dark overlay with cutout
        CustomPaint(
          size: Size.infinite,
          painter: QRScannerOverlayPainter(
            cutOutSize: cutOutSize,
            borderColor: borderColor,
            borderWidth: borderWidth,
            borderRadius: borderRadius,
            overlayColor: overlayColor,
          ),
        ),
        
        // Corner borders
        Center(
          child: Container(
            width: cutOutSize,
            height: cutOutSize,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(borderRadius),
            ),
            child: Stack(
              children: [
                // Top-left corner
                Positioned(
                  top: 0,
                  left: 0,
                  child: Container(
                    width: 30,
                    height: 30,
                    decoration: BoxDecoration(
                      border: Border(
                        top: BorderSide(color: borderColor, width: borderWidth),
                        left: BorderSide(color: borderColor, width: borderWidth),
                      ),
                      borderRadius: BorderRadius.only(
                        topLeft: Radius.circular(borderRadius),
                      ),
                    ),
                  ),
                ),
                
                // Top-right corner
                Positioned(
                  top: 0,
                  right: 0,
                  child: Container(
                    width: 30,
                    height: 30,
                    decoration: BoxDecoration(
                      border: Border(
                        top: BorderSide(color: borderColor, width: borderWidth),
                        right: BorderSide(color: borderColor, width: borderWidth),
                      ),
                      borderRadius: BorderRadius.only(
                        topRight: Radius.circular(borderRadius),
                      ),
                    ),
                  ),
                ),
                
                // Bottom-left corner
                Positioned(
                  bottom: 0,
                  left: 0,
                  child: Container(
                    width: 30,
                    height: 30,
                    decoration: BoxDecoration(
                      border: Border(
                        bottom: BorderSide(color: borderColor, width: borderWidth),
                        left: BorderSide(color: borderColor, width: borderWidth),
                      ),
                      borderRadius: BorderRadius.only(
                        bottomLeft: Radius.circular(borderRadius),
                      ),
                    ),
                  ),
                ),
                
                // Bottom-right corner
                Positioned(
                  bottom: 0,
                  right: 0,
                  child: Container(
                    width: 30,
                    height: 30,
                    decoration: BoxDecoration(
                      border: Border(
                        bottom: BorderSide(color: borderColor, width: borderWidth),
                        right: BorderSide(color: borderColor, width: borderWidth),
                      ),
                      borderRadius: BorderRadius.only(
                        bottomRight: Radius.circular(borderRadius),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
        
        // Scanning line animation (optional)
        _ScanningLine(
          cutOutSize: cutOutSize,
          borderColor: borderColor,
        ),
      ],
    );
  }
}

class QRScannerOverlayPainter extends CustomPainter {
  final double cutOutSize;
  final Color borderColor;
  final double borderWidth;
  final double borderRadius;
  final Color overlayColor;

  QRScannerOverlayPainter({
    required this.cutOutSize,
    required this.borderColor,
    required this.borderWidth,
    required this.borderRadius,
    required this.overlayColor,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = overlayColor
      ..style = PaintingStyle.fill;

    // Calculate the center position for the cutout
    final centerX = size.width / 2;
    final centerY = size.height / 2;
    final cutOutRect = Rect.fromCenter(
      center: Offset(centerX, centerY),
      width: cutOutSize,
      height: cutOutSize,
    );

    // Create the overlay path with cutout
    final overlayPath = Path()
      ..addRect(Rect.fromLTWH(0, 0, size.width, size.height))
      ..addRRect(RRect.fromRectAndRadius(
        cutOutRect,
        Radius.circular(borderRadius),
      ))
      ..fillType = PathFillType.evenOdd;

    canvas.drawPath(overlayPath, paint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

class _ScanningLine extends StatefulWidget {
  final double cutOutSize;
  final Color borderColor;

  const _ScanningLine({
    required this.cutOutSize,
    required this.borderColor,
  });

  @override
  State<_ScanningLine> createState() => _ScanningLineState();
}

class _ScanningLineState extends State<_ScanningLine>
    with SingleTickerProviderStateMixin {
  late AnimationController _animationController;
  late Animation<double> _animation;

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
      duration: const Duration(seconds: 2),
      vsync: this,
    )..repeat(reverse: true);

    _animation = Tween<double>(
      begin: 0.0,
      end: 1.0,
    ).animate(CurvedAnimation(
      parent: _animationController,
      curve: Curves.easeInOut,
    ));
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Container(
        width: widget.cutOutSize,
        height: widget.cutOutSize,
        child: AnimatedBuilder(
          animation: _animation,
          builder: (context, child) {
            return Stack(
              children: [
                Positioned(
                  top: widget.cutOutSize * _animation.value - 1,
                  left: 0,
                  right: 0,
                  child: Container(
                    height: 2,
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        colors: [
                          Colors.transparent,
                          widget.borderColor.withOpacity(0.8),
                          Colors.transparent,
                        ],
                      ),
                      boxShadow: [
                        BoxShadow(
                          color: widget.borderColor.withOpacity(0.3),
                          blurRadius: 4,
                          spreadRadius: 1,
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}

// Alternative simpler version without animation
class SimpleQRScannerOverlay extends StatelessWidget {
  final Color borderColor;
  final double cutOutSize;
  final double borderWidth;
  final Color overlayColor;

  const SimpleQRScannerOverlay({
    Key? key,
    this.borderColor = Colors.green,
    required this.cutOutSize,
    this.borderWidth = 3.0,
    this.overlayColor = const Color.fromRGBO(0, 0, 0, 0.5),
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return CustomPaint(
      size: Size.infinite,
      painter: SimpleOverlayPainter(
        cutOutSize: cutOutSize,
        borderColor: borderColor,
        borderWidth: borderWidth,
        overlayColor: overlayColor,
      ),
    );
  }
}

class SimpleOverlayPainter extends CustomPainter {
  final double cutOutSize;
  final Color borderColor;
  final double borderWidth;
  final Color overlayColor;

  SimpleOverlayPainter({
    required this.cutOutSize,
    required this.borderColor,
    required this.borderWidth,
    required this.overlayColor,
  });

  @override
  void paint(Canvas canvas, Size size) {
    // Draw overlay
    final overlayPaint = Paint()
      ..color = overlayColor
      ..style = PaintingStyle.fill;

    final centerX = size.width / 2;
    final centerY = size.height / 2;
    final cutOutRect = Rect.fromCenter(
      center: Offset(centerX, centerY),
      width: cutOutSize,
      height: cutOutSize,
    );

    final overlayPath = Path()
      ..addRect(Rect.fromLTWH(0, 0, size.width, size.height))
      ..addRect(cutOutRect)
      ..fillType = PathFillType.evenOdd;

    canvas.drawPath(overlayPath, overlayPaint);

    // Draw border
    final borderPaint = Paint()
      ..color = borderColor
      ..style = PaintingStyle.stroke
      ..strokeWidth = borderWidth;

    canvas.drawRect(cutOutRect, borderPaint);

    // Draw corner decorations
    final cornerLength = 20.0;
    final cornerPaint = Paint()
      ..color = borderColor
      ..style = PaintingStyle.stroke
      ..strokeWidth = borderWidth + 1;

    // Top-left corners
    canvas.drawLine(
      Offset(cutOutRect.left, cutOutRect.top + cornerLength),
      Offset(cutOutRect.left, cutOutRect.top),
      cornerPaint,
    );
    canvas.drawLine(
      Offset(cutOutRect.left, cutOutRect.top),
      Offset(cutOutRect.left + cornerLength, cutOutRect.top),
      cornerPaint,
    );

    // Top-right corners
    canvas.drawLine(
      Offset(cutOutRect.right - cornerLength, cutOutRect.top),
      Offset(cutOutRect.right, cutOutRect.top),
      cornerPaint,
    );
    canvas.drawLine(
      Offset(cutOutRect.right, cutOutRect.top),
      Offset(cutOutRect.right, cutOutRect.top + cornerLength),
      cornerPaint,
    );

    // Bottom-left corners
    canvas.drawLine(
      Offset(cutOutRect.left, cutOutRect.bottom - cornerLength),
      Offset(cutOutRect.left, cutOutRect.bottom),
      cornerPaint,
    );
    canvas.drawLine(
      Offset(cutOutRect.left, cutOutRect.bottom),
      Offset(cutOutRect.left + cornerLength, cutOutRect.bottom),
      cornerPaint,
    );

    // Bottom-right corners
    canvas.drawLine(
      Offset(cutOutRect.right - cornerLength, cutOutRect.bottom),
      Offset(cutOutRect.right, cutOutRect.bottom),
      cornerPaint,
    );
    canvas.drawLine(
      Offset(cutOutRect.right, cutOutRect.bottom - cornerLength),
      Offset(cutOutRect.right, cutOutRect.bottom),
      cornerPaint,
    );
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}