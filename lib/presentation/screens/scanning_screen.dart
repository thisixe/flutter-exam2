import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:image_picker/image_picker.dart';
import 'dart:math';
import '../theme/app_theme.dart';
import '../blocs/scanner/scanner_cubit.dart';
import '../blocs/scanner/scanner_state.dart';
import '../../core/router/app_router.dart';

@RoutePage()
class ScanningScreen extends StatefulWidget {
  const ScanningScreen({super.key});

  @override
  State<ScanningScreen> createState() => _ScanningScreenState();
}

class _ScanningScreenState extends State<ScanningScreen>
    with SingleTickerProviderStateMixin {
  late AnimationController _cornerController;
  final ImagePicker _picker = ImagePicker();

  @override
  void initState() {
    super.initState();
    _cornerController = AnimationController(
      duration: const Duration(milliseconds: 2000),
      vsync: this,
    )..repeat();
  }

  @override
  void dispose() {
    _cornerController.dispose();
    super.dispose();
  }

  Future<void> _captureImage() async {
    try {
      final XFile? image = await _picker.pickImage(
        source: ImageSource.camera,
        maxWidth: 1920,
        maxHeight: 1080,
        imageQuality: 85,
      );

      if (image != null && mounted) {
        context.read<ScannerCubit>().scanAndAnalyze(image.path);
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Camera error: $e')),
        );
      }
    }
  }

  Future<void> _pickFromGallery() async {
    try {
      final XFile? image = await _picker.pickImage(
        source: ImageSource.gallery,
        maxWidth: 1920,
        maxHeight: 1080,
      );

      if (image != null && mounted) {
        context.read<ScannerCubit>().scanAndAnalyze(image.path);
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Gallery error: $e')),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return BlocListener<ScannerCubit, ScannerState>(
      listener: (context, state) {
        if (state is ScannerSuccess) {
          context.router.replace(ResultsRoute(
            medication: state.medication,
          ));
        } else if (state is ScannerFailure) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(state.error),
              backgroundColor: AppTheme.dangerColor,
            ),
          );
          context.read<ScannerCubit>().reset();
        }
      },
      child: BlocBuilder<ScannerCubit, ScannerState>(
        builder: (context, state) {
          final isProcessing = state is ScannerProcessingOCR || state is ScannerAnalyzingAI;

          return Scaffold(
            extendBodyBehindAppBar: true,
            appBar: AppBar(
              backgroundColor: Colors.transparent,
              elevation: 0,
              leading: Container(
                margin: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: Colors.black.withValues(alpha: 0.3),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Material(
                  color: Colors.transparent,
                  child: InkWell(
                    onTap: () => context.router.maybePop(),
                    borderRadius: BorderRadius.circular(8),
                    child: const Icon(Icons.close_rounded, color: Colors.white),
                  ),
                ),
              ),
            ),
            body: Stack(
              fit: StackFit.expand,
              children: [
                // Camera placeholder background
                Container(
                  color: Colors.black,
                  child: const Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(Icons.camera_alt_rounded, size: 120, color: Colors.grey),
                        SizedBox(height: 16),
                        Text(
                          'Tap buttons below to\ncapture or select image',
                          style: TextStyle(color: Colors.grey, fontSize: 16),
                          textAlign: TextAlign.center,
                        ),
                      ],
                    ),
                  ),
                ),

                // Scan overlay
                if (!isProcessing)
                  Center(
                    child: AnimatedBuilder(
                      animation: _cornerController,
                      builder: (context, child) {
                        return CustomPaint(
                          painter: ScanFramePainter(progress: _cornerController.value),
                          size: const Size(280, 280),
                        );
                      },
                    ),
                  ),

                // Processing overlay
                if (isProcessing)
                  Container(
                    color: Colors.black.withValues(alpha: 0.7),
                    child: Center(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          const SizedBox(
                            width: 80,
                            height: 80,
                            child: CircularProgressIndicator(
                              strokeWidth: 3,
                              valueColor: AlwaysStoppedAnimation(AppTheme.primaryColor),
                            ),
                          ),
                          const SizedBox(height: 24),
                          AnimatedContainer(
                            duration: const Duration(milliseconds: 500),
                            padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
                            decoration: BoxDecoration(
                              color: AppTheme.primaryColor.withValues(alpha: 0.2),
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: Text(
                              state is ScannerProcessingOCR
                                  ? '📸 Scanning text...'
                                  : '🧠 AI analyzing...',
                              style: Theme.of(context).textTheme.titleLarge!.copyWith(color: Colors.white),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),

                // Bottom controls
                if (!isProcessing)
                  Positioned(
                    bottom: 0,
                    left: 0,
                    right: 0,
                    child: Container(
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          begin: Alignment.bottomCenter,
                          end: Alignment.topCenter,
                          colors: [
                            Colors.black.withValues(alpha: 0.8),
                            Colors.black.withValues(alpha: 0.4),
                            Colors.transparent,
                          ],
                        ),
                      ),
                      padding: const EdgeInsets.all(24),
                      child: SafeArea(
                        top: false,
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                          children: [
                            // Gallery button
                            GestureDetector(
                              onTap: _pickFromGallery,
                              child: Container(
                                width: 56,
                                height: 56,
                                decoration: BoxDecoration(
                                  color: Colors.white.withValues(alpha: 0.2),
                                  borderRadius: BorderRadius.circular(16),
                                ),
                                child: const Icon(Icons.photo_library_rounded, color: Colors.white, size: 28),
                              ),
                            ),
                            // Capture button
                            GestureDetector(
                              onTap: _captureImage,
                              child: Container(
                                width: 80,
                                height: 80,
                                decoration: BoxDecoration(
                                  color: AppTheme.primaryColor,
                                  borderRadius: BorderRadius.circular(40),
                                  boxShadow: [
                                    BoxShadow(
                                      color: AppTheme.primaryColor.withValues(alpha: 0.4),
                                      blurRadius: 16,
                                      spreadRadius: 2,
                                    ),
                                  ],
                                ),
                                child: const Icon(Icons.camera_rounded, color: Colors.white, size: 36),
                              ),
                            ),
                            // Spacer
                            const SizedBox(width: 56),
                          ],
                        ),
                      ),
                    ),
                  ),
              ],
            ),
          );
        },
      ),
    );
  }
}

class ScanFramePainter extends CustomPainter {
  final double progress;
  ScanFramePainter({required this.progress});

  @override
  void paint(Canvas canvas, Size size) {
    final cornerSize = 40.0;
    final paint = Paint()
      ..color = AppTheme.primaryColor
      ..strokeWidth = 3
      ..style = PaintingStyle.stroke;

    final animPaint = Paint()
      ..color = AppTheme.accentColor.withValues(alpha: 0.6 + (sin(progress * 6.28) * 0.4))
      ..strokeWidth = 3
      ..style = PaintingStyle.stroke;

    final rect = Rect.fromLTWH(0, 0, size.width, size.height);

    // Corner lines
    canvas.drawLine(rect.topLeft, rect.topLeft + Offset(cornerSize, 0), paint);
    canvas.drawLine(rect.topLeft, rect.topLeft + Offset(0, cornerSize), paint);
    canvas.drawLine(rect.topRight, rect.topRight + Offset(-cornerSize, 0), paint);
    canvas.drawLine(rect.topRight, rect.topRight + Offset(0, cornerSize), paint);
    canvas.drawLine(rect.bottomLeft, rect.bottomLeft + Offset(cornerSize, 0), paint);
    canvas.drawLine(rect.bottomLeft, rect.bottomLeft + Offset(0, -cornerSize), paint);
    canvas.drawLine(rect.bottomRight, rect.bottomRight + Offset(-cornerSize, 0), paint);
    canvas.drawLine(rect.bottomRight, rect.bottomRight + Offset(0, -cornerSize), paint);

    // Animated scanning line
    final lineY = rect.top + (rect.height * progress);
    canvas.drawLine(Offset(rect.left, lineY), Offset(rect.right, lineY), animPaint);
  }

  @override
  bool shouldRepaint(ScanFramePainter oldDelegate) => oldDelegate.progress != progress;
}
