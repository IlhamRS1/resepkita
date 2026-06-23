import 'package:camera/camera.dart';
import 'package:flutter/material.dart';
import 'package:resepkita/services/camera_service.dart';
import 'package:resepkita/services/ingredient_detection_service.dart';
import 'package:resepkita/theme/app_colors.dart';
import 'package:resepkita/screens/scan_result_screen.dart';
import 'package:resepkita/theme/app_text_styles.dart';
import 'package:resepkita/widgets/ingredient_chip.dart';

class CameraScreen extends StatefulWidget {
  const CameraScreen({super.key});

  @override
  State<CameraScreen> createState() => _CameraScreenState();
}

class _CameraScreenState extends State<CameraScreen> {
  late CameraService _cameraService;
  late IngredientDetectionService _detectionService;
  late FlashMode _currentFlashMode;
  bool _isDetecting = false;
  bool _isFlashOn = false;

  @override
  void initState() {
    super.initState();
    _cameraService = CameraService();
    _detectionService = IngredientDetectionService();
    _currentFlashMode = FlashMode.off;
    _initializeCamera();
  }

  Future<void> _initializeCamera() async {
    try {
      // Request camera permission
      final hasPermission = await _cameraService.requestCameraPermission();
      if (!hasPermission) {
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Text('Izin kamera ditolak'),
              duration: Duration(seconds: 2),
            ),
          );
          Navigator.of(context).pop();
        }
        return;
      }

      // Initialize cameras
      await _cameraService.initializeCameras();

      // Initialize camera controller
      await _cameraService.initializeCamera();

      if (mounted) {
        setState(() {});
      }
    } catch (e) {
      debugPrint('Camera initialization error: $e');
      if (mounted) {
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(content: Text('Error: $e')));
        Navigator.of(context).pop();
      }
    }
  }

  Future<void> _takePicture() async {
    setState(() {
      _isDetecting = true;
    });

    try {
      final imagePath = await _cameraService.takePicture();

      if (imagePath != null) {
        // Simulate ingredient detection
        await _detectionService.detectIngredients(imagePath);

        if (mounted) {
          setState(() {
            _isDetecting = false;
          });

          Navigator.of(context).push(
            MaterialPageRoute(
              builder: (context) => ScanResultScreen(
                ingredients: _detectionService.getDetectedIngredients(),
              ),
            ),
          );
        }
      }
    } catch (e) {
      debugPrint('Error taking picture: $e');
      if (mounted) {
        setState(() {
          _isDetecting = false;
        });
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(content: Text('Error: $e')));
      }
    }
  }

  void _showDetectionResult() {
    final ingredients = _detectionService.getDetectedIngredients();
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Terdeteksi: ${ingredients.join(", ")}'),
        duration: const Duration(seconds: 3),
      ),
    );
  }

  Future<void> _toggleFlash() async {
    try {
      setState(() {
        _isFlashOn = !_isFlashOn;
        _currentFlashMode = _isFlashOn ? FlashMode.torch : FlashMode.off;
      });
      await _cameraService.toggleFlash(_currentFlashMode);
    } catch (e) {
      debugPrint('Error toggling flash: $e');
    }
  }

  @override
  void dispose() {
    _cameraService.dispose();
    _detectionService.clearDetectedIngredients();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (!_cameraService.isControllerInitialized) {
      return Scaffold(
        backgroundColor: Colors.black,
        body: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const CircularProgressIndicator(color: Colors.white),
              const SizedBox(height: 16),
              Text(
                'Initializing Camera...',
                style: AppTextStyles.bodyMedium.copyWith(color: Colors.white),
              ),
            ],
          ),
        ),
      );
    }

    return Scaffold(
      backgroundColor: Colors.black,
      body: Stack(
        children: [
          // Camera preview
          Positioned.fill(child: CameraPreview(_cameraService.controller)),

          // Corner markers
          Positioned.fill(child: _buildCornerMarkers()),

          // Center scan line
          Positioned.fill(child: _buildCenterLine()),

          // Header
          Positioned(top: 0, left: 0, right: 0, child: _buildHeader()),

          // Bottom detected ingredients
          Positioned(bottom: 0, left: 0, right: 0, child: _buildBottomPanel()),

          // Center capture button
          Positioned(
            bottom: 40,
            left: 0,
            right: 0,
            child: _buildCaptureButton(),
          ),

          // Side buttons
          Positioned(
            bottom: 40,
            left: 20,
            child: _buildSideButton(
              icon: Icons.image_outlined,
              onTap: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('Gallery akan segera hadir')),
                );
              },
            ),
          ),
          Positioned(
            bottom: 40,
            right: 20,
            child: _buildSideButton(
              icon: Icons.history,
              onTap: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('History akan segera hadir')),
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildHeader() {
    return SafeArea(
      bottom: false,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            GestureDetector(
              onTap: () => Navigator.of(context).pop(),
              child: Container(
                width: 44,
                height: 44,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: Colors.black.withOpacity(0.5),
                ),
                child: const Icon(
                  Icons.arrow_back,
                  color: Colors.white,
                  size: 24,
                ),
              ),
            ),
            Text(
              'Scan Bahan',
              style: AppTextStyles.headlineSmall.copyWith(color: Colors.white),
            ),
            GestureDetector(
              onTap: _toggleFlash,
              child: Container(
                width: 44,
                height: 44,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: _isFlashOn
                      ? AppColors.primaryContainer
                      : Colors.black.withOpacity(0.5),
                ),
                child: Icon(
                  _isFlashOn ? Icons.flash_on : Icons.flash_off,
                  color: Colors.white,
                  size: 24,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildCornerMarkers() {
    return Center(
      child: Container(
        width: 280,
        height: 280,
        decoration: BoxDecoration(
          border: Border.all(color: Colors.transparent),
        ),
        child: Stack(
          children: [
            // Top-left corner
            Positioned(top: 0, left: 0, child: _buildCorner(Alignment.topLeft)),
            // Top-right corner
            Positioned(
              top: 0,
              right: 0,
              child: _buildCorner(Alignment.topRight),
            ),
            // Bottom-left corner
            Positioned(
              bottom: 0,
              left: 0,
              child: _buildCorner(Alignment.bottomLeft),
            ),
            // Bottom-right corner
            Positioned(
              bottom: 0,
              right: 0,
              child: _buildCorner(Alignment.bottomRight),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildCorner(Alignment alignment) {
    const cornerSize = 40.0;
    const borderWidth = 4.0;

    return Container(
      width: cornerSize,
      height: cornerSize,
      decoration: BoxDecoration(
        border: Border(
          top: alignment == Alignment.topLeft || alignment == Alignment.topRight
              ? const BorderSide(color: Colors.white, width: borderWidth)
              : BorderSide.none,
          left:
              alignment == Alignment.topLeft ||
                  alignment == Alignment.bottomLeft
              ? const BorderSide(color: Colors.white, width: borderWidth)
              : BorderSide.none,
          bottom:
              alignment == Alignment.bottomLeft ||
                  alignment == Alignment.bottomRight
              ? const BorderSide(color: Colors.white, width: borderWidth)
              : BorderSide.none,
          right:
              alignment == Alignment.topRight ||
                  alignment == Alignment.bottomRight
              ? const BorderSide(color: Colors.white, width: borderWidth)
              : BorderSide.none,
        ),
      ),
    );
  }

  Widget _buildCenterLine() {
    return Center(
      child: CustomPaint(
        size: Size(MediaQuery.of(context).size.width, 2),
        painter: CenterLinePainter(),
      ),
    );
  }

  Widget _buildBottomPanel() {
    final ingredients = _detectionService.getDetectedIngredients();

    return Container(
      decoration: BoxDecoration(
        color: Colors.black.withOpacity(0.7),
        borderRadius: const BorderRadius.only(
          topLeft: Radius.circular(20),
          topRight: Radius.circular(20),
        ),
      ),
      child: SafeArea(
        top: false,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              if (ingredients.isEmpty)
                Center(
                  child: Text(
                    'Scan untuk mendeteksi bahan',
                    style: AppTextStyles.bodyMedium.copyWith(
                      color: Colors.white70,
                    ),
                  ),
                )
              else
                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: ingredients
                      .map(
                        (ingredient) => IngredientChip(
                          label: ingredient,
                          onRemove: () {
                            setState(() {
                              _detectionService.removeIngredient(ingredient);
                            });
                          },
                        ),
                      )
                      .toList(),
                ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildCaptureButton() {
    return Center(
      child: GestureDetector(
        onTap: _isDetecting ? null : _takePicture,
        child: Container(
          width: 80,
          height: 80,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: AppColors.primaryContainer,
            border: Border.all(color: Colors.white.withOpacity(0.3), width: 3),
            boxShadow: [
              BoxShadow(
                color: AppColors.primaryContainer.withOpacity(0.5),
                blurRadius: 20,
                spreadRadius: 5,
              ),
            ],
          ),
          child: _isDetecting
              ? const CircularProgressIndicator(
                  color: Colors.white,
                  strokeWidth: 2,
                )
              : Icon(Icons.camera_alt, color: Colors.white, size: 40),
        ),
      ),
    );
  }

  Widget _buildSideButton({
    required IconData icon,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 50,
        height: 50,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          color: Colors.black.withOpacity(0.6),
        ),
        child: Icon(icon, color: Colors.white, size: 24),
      ),
    );
  }
}

class CenterLinePainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = AppColors.primaryContainer
      ..strokeWidth = 2;

    canvas.drawLine(
      Offset(0, size.height / 2),
      Offset(size.width, size.height / 2),
      paint,
    );
  }

  @override
  bool shouldRepaint(CenterLinePainter oldDelegate) => false;
}
