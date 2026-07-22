import 'dart:async';
import 'dart:io';
import 'package:flutter/material.dart';
import 'package:camera/camera.dart';

class CameraScanScreen extends StatefulWidget {
  const CameraScanScreen({super.key});

  @override
  State<CameraScanScreen> createState() => _CameraScanScreenState();
}

class _CameraScanScreenState extends State<CameraScanScreen> {
  late CameraController _cameraController;
  late List<CameraDescription> _cameras;
  bool _isInitialized = false;
  bool _isCapturing = false;
  final List<String> _capturedPages = [];
  int? _viewingIndex;

  @override
  void initState() {
    super.initState();
    _initCamera();
  }

  Future<void> _initCamera() async {
    try {
      _cameras = await availableCameras();
      if (_cameras.isEmpty) {
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Text('No camera found on this device'),
              backgroundColor: Colors.red,
            ),
          );
          Navigator.pop(context);
        }
        return;
      }

      _cameraController = CameraController(
        _cameras.first,
        ResolutionPreset.high,
        enableAudio: false,
      );

      await _cameraController.initialize();
      if (mounted) {
        setState(() => _isInitialized = true);
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Camera error: $e'),
            backgroundColor: Colors.red,
          ),
        );
        Navigator.pop(context);
      }
    }
  }

  Future<void> _capturePhoto() async {
    if (_isCapturing || !_cameraController.value.isInitialized) return;

    setState(() => _isCapturing = true);

    try {
      final XFile photo = await _cameraController.takePicture();
      setState(() {
        _capturedPages.add(photo.path);
        _isCapturing = false;
      });
    } catch (e) {
      setState(() => _isCapturing = false);
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Failed to capture: $e'),
            backgroundColor: Colors.red,
          ),
        );
      }
    }
  }

  void _removePage(int index) {
    setState(() {
      _capturedPages.removeAt(index);
      if (_viewingIndex != null) {
        if (_capturedPages.isEmpty) {
          _viewingIndex = null;
        } else if (_viewingIndex! >= _capturedPages.length) {
          _viewingIndex = _capturedPages.length - 1;
        }
      }
    });
  }

  void _done() {
    if (_capturedPages.isEmpty) return;
    Navigator.pop(context, List<String>.from(_capturedPages));
  }

  @override
  void dispose() {
    if (_isInitialized) {
      _cameraController.dispose();
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        title: Text(
          _capturedPages.isEmpty
              ? 'Scan Document'
              : '${_capturedPages.length} Page${_capturedPages.length > 1 ? 's' : ''} Scanned',
        ),
        backgroundColor: Colors.black,
        foregroundColor: Colors.white,
        actions: [
          if (_capturedPages.isNotEmpty)
            TextButton(
              onPressed: _done,
              child: Text(
                'DONE (${_capturedPages.length})',
                style: const TextStyle(
                  color: Colors.green,
                  fontWeight: FontWeight.bold,
                  fontSize: 16,
                ),
              ),
            ),
          if (_cameras.length > 1)
            IconButton(
              icon: const Icon(Icons.cameraswitch),
              onPressed: () async {
                final newIndex =
                    _cameras.indexOf(_cameraController.description) == 0 ? 1 : 0;
                await _cameraController.dispose();
                _cameraController = CameraController(
                  _cameras[newIndex],
                  ResolutionPreset.high,
                  enableAudio: false,
                );
                await _cameraController.initialize();
                setState(() {});
              },
            ),
        ],
      ),
      body: _viewingIndex != null ? _buildPageViewer() : _buildCameraView(),
    );
  }

  Widget _buildCameraView() {
    if (!_isInitialized) {
      return const Center(
        child: CircularProgressIndicator(color: Colors.white),
      );
    }

    return Column(
      children: [
        Expanded(
          child: Stack(
            alignment: Alignment.center,
            children: [
              CameraPreview(_cameraController),
              _buildScanOverlay(),
              Positioned(
                top: 16,
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                  decoration: BoxDecoration(
                    color: Colors.black54,
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: const Text(
                    'Align document within the frame',
                    style: TextStyle(color: Colors.white, fontSize: 14),
                  ),
                ),
              ),
              if (_capturedPages.isNotEmpty)
                Positioned(
                  top: 16,
                  right: 16,
                  child: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                    decoration: BoxDecoration(
                      color: const Color(0xFF1A237E),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Text(
                      '${_capturedPages.length} page${_capturedPages.length > 1 ? 's' : ''}',
                      style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
                    ),
                  ),
                ),
            ],
          ),
        ),
        if (_capturedPages.isNotEmpty)
          Container(
            height: 90,
            color: Colors.black,
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
              itemCount: _capturedPages.length + 1,
              itemBuilder: (context, index) {
                if (index == _capturedPages.length) {
                  return GestureDetector(
                    onTap: () {},
                    child: Container(
                      width: 65,
                      margin: const EdgeInsets.only(right: 8),
                      decoration: BoxDecoration(
                        color: Colors.white.withValues(alpha: 0.1),
                        borderRadius: BorderRadius.circular(8),
                        border: Border.all(color: Colors.white24, width: 1),
                      ),
                      child: const Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(Icons.add, color: Colors.white54, size: 24),
                          SizedBox(height: 4),
                          Text('Next', style: TextStyle(color: Colors.white54, fontSize: 10)),
                        ],
                      ),
                    ),
                  );
                }
                return GestureDetector(
                  onTap: () => setState(() => _viewingIndex = index),
                  child: Stack(
                    children: [
                      Container(
                        width: 65,
                        margin: const EdgeInsets.only(right: 8),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(8),
                          border: Border.all(color: Colors.green, width: 2),
                        ),
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(6),
                          child: Image.file(
                            File(_capturedPages[index]),
                            fit: BoxFit.cover,
                          ),
                        ),
                      ),
                      Positioned(
                        top: -4,
                        right: -4,
                        child: GestureDetector(
                          onTap: () => _removePage(index),
                          child: Container(
                            width: 20,
                            height: 20,
                            decoration: const BoxDecoration(
                              color: Colors.red,
                              shape: BoxShape.circle,
                            ),
                            child: const Icon(Icons.close, size: 12, color: Colors.white),
                          ),
                        ),
                      ),
                      Positioned(
                        bottom: 2,
                        left: 2,
                        child: Container(
                          padding: const EdgeInsets.symmetric(horizontal: 5, vertical: 1),
                          decoration: BoxDecoration(
                            color: Colors.black54,
                            borderRadius: BorderRadius.circular(4),
                          ),
                          child: Text(
                            '${index + 1}',
                            style: const TextStyle(color: Colors.white, fontSize: 10, fontWeight: FontWeight.bold),
                          ),
                        ),
                      ),
                    ],
                  ),
                );
              },
            ),
          ),
        Container(
          padding: const EdgeInsets.only(bottom: 30, top: 10),
          color: Colors.black,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              _buildCaptureButton(),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildPageViewer() {
    if (_viewingIndex == null || _capturedPages.isEmpty) return const SizedBox();

    return Column(
      children: [
        Expanded(
          child: Stack(
            alignment: Alignment.center,
            children: [
              Image.file(
                File(_capturedPages[_viewingIndex!]),
                width: double.infinity,
                fit: BoxFit.contain,
              ),
              Positioned(
                top: 16,
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                  decoration: BoxDecoration(
                    color: Colors.black54,
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Text(
                    'Page ${_viewingIndex! + 1} of ${_capturedPages.length}',
                    style: const TextStyle(color: Colors.white, fontSize: 14),
                  ),
                ),
              ),
              if (_capturedPages.length > 1)
                Positioned(
                  left: 8,
                  child: IconButton(
                    onPressed: _viewingIndex! > 0
                        ? () => setState(() => _viewingIndex = _viewingIndex! - 1)
                        : null,
                    icon: Icon(
                      Icons.arrow_back_ios,
                      color: _viewingIndex! > 0 ? Colors.white : Colors.white24,
                      size: 36,
                    ),
                  ),
                ),
              if (_capturedPages.length > 1)
                Positioned(
                  right: 8,
                  child: IconButton(
                    onPressed: _viewingIndex! < _capturedPages.length - 1
                        ? () => setState(() => _viewingIndex = _viewingIndex! + 1)
                        : null,
                    icon: Icon(
                      Icons.arrow_forward_ios,
                      color: _viewingIndex! < _capturedPages.length - 1
                          ? Colors.white
                          : Colors.white24,
                      size: 36,
                    ),
                  ),
                ),
            ],
          ),
        ),
        Container(
          padding: const EdgeInsets.all(16),
          color: Colors.black,
          child: Row(
            children: [
              Expanded(
                child: ElevatedButton.icon(
                  onPressed: () {
                    _removePage(_viewingIndex!);
                    if (_capturedPages.isEmpty) {
                      _viewingIndex = null;
                    }
                  },
                  icon: const Icon(Icons.delete_outline),
                  label: const Text('Remove Page'),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.red,
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(vertical: 14),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                  ),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: ElevatedButton.icon(
                  onPressed: () => setState(() => _viewingIndex = null),
                  icon: const Icon(Icons.camera_alt),
                  label: const Text('Add More'),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF1A237E),
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(vertical: 14),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                  ),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: ElevatedButton.icon(
                  onPressed: _done,
                  icon: const Icon(Icons.check),
                  label: const Text('Done'),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.green,
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(vertical: 14),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                  ),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildScanOverlay() {
    return CustomPaint(
      size: Size.infinite,
      painter: _ScanOverlayPainter(),
    );
  }

  Widget _buildCaptureButton() {
    return GestureDetector(
      onTap: _isCapturing ? null : _capturePhoto,
      child: Container(
        width: 80,
        height: 80,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          border: Border.all(color: Colors.white, width: 4),
        ),
        child: Container(
          margin: const EdgeInsets.all(6),
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: _isCapturing ? Colors.grey : Colors.white,
          ),
          child: _isCapturing
              ? const Padding(
                  padding: EdgeInsets.all(20),
                  child: CircularProgressIndicator(color: Colors.black, strokeWidth: 2),
                )
              : const Icon(Icons.camera, color: Colors.black, size: 30),
        ),
      ),
    );
  }
}

class _ScanOverlayPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = Colors.white.withValues(alpha: 0.8)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 3;

    final cornerPaint = Paint()
      ..color = const Color(0xFF1A237E)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 6;

    final double width = size.width * 0.85;
    final double height = size.height * 0.6;
    final double left = (size.width - width) / 2;
    final double top = (size.height - height) / 2 - 40;
    final double cornerLength = 40;

    final rect = Rect.fromLTWH(left, top, width, height);

    canvas.drawRect(rect, paint);

    canvas.drawLine(Offset(left, top), Offset(left + cornerLength, top), cornerPaint);
    canvas.drawLine(Offset(left, top), Offset(left, top + cornerLength), cornerPaint);

    canvas.drawLine(Offset(left + width, top), Offset(left + width - cornerLength, top), cornerPaint);
    canvas.drawLine(Offset(left + width, top), Offset(left + width, top + cornerLength), cornerPaint);

    canvas.drawLine(Offset(left, top + height), Offset(left + cornerLength, top + height), cornerPaint);
    canvas.drawLine(Offset(left, top + height), Offset(left, top + height - cornerLength), cornerPaint);

    canvas.drawLine(Offset(left + width, top + height), Offset(left + width - cornerLength, top + height), cornerPaint);
    canvas.drawLine(Offset(left + width, top + height), Offset(left + width, top + height - cornerLength), cornerPaint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
