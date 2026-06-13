import 'dart:io'; 
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'feedback_bloc.dart';
import 'thank_you_screen.dart';

class MediaCollectionScreen extends StatefulWidget {
  const MediaCollectionScreen({super.key});

  @override
  State<MediaCollectionScreen> createState() => _MediaCollectionScreenState();
}

class _MediaCollectionScreenState extends State<MediaCollectionScreen> {
  final ImagePicker _picker = ImagePicker();
  final List<String> _mediaPaths = [];

  @override
  void initState() {
    super.initState();
    // Read the BLoC to see if we caught a photo during a crash
    final recoveredPath = context.read<FeedbackBloc>().state.recoveredImagePath;
    
    if (recoveredPath != null && recoveredPath.isNotEmpty) {
      _mediaPaths.add(recoveredPath);
    }
  }
  
  // 1. Existing Gallery Logic
  Future<void> _pickImages() async {
    final List<XFile> images = await _picker.pickMultiImage();
    if (images.isNotEmpty) {
      setState(() {
        _mediaPaths.addAll(images.map((image) => image.path));
      });
    }
  }

  // 🔴 2. NEW: Camera Logic
  Future<void> _takePhoto() async {
    // pickImage with ImageSource.camera triggers the device camera
    final XFile? image = await _picker.pickImage(source: ImageSource.camera);
    
    // If they actually took a photo (didn't back out), add it to the list
    if (image != null) {
      setState(() {
        _mediaPaths.add(image.path);
      });
    }
  }

  void _removeImage(int index) {
    setState(() {
      _mediaPaths.removeAt(index);
    });
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<FeedbackBloc, FeedbackState>(
      listener: (context, state) {
        if (state.isSuccess) {
          Navigator.pushAndRemoveUntil(
            context,
            MaterialPageRoute(builder: (_) => const ThankYouScreen()),
            (route) => false,
          );
        }
      },
      builder: (context, state) {
        return Scaffold(
          appBar: AppBar(title: const Text('Attach Media'), centerTitle: true),
          body: SafeArea(
            child: Padding(
              padding: const EdgeInsets.all(24.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  const Text(
                    'Got any screenshots?',
                    style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 16),
                  
                  // 🔴 3. NEW: Side-by-side buttons for Camera and Gallery
                  Row(
                    children: [
                      Expanded(
                        child: OutlinedButton.icon(
                          onPressed: _takePhoto,
                          icon: const Icon(Icons.camera_alt),
                          label: const Text('Camera'),
                          style: OutlinedButton.styleFrom(
                            padding: const EdgeInsets.symmetric(vertical: 12),
                            side: BorderSide(color: Colors.cyan.shade600, width: 2),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(width: 16),
                      Expanded(
                        child: ElevatedButton.icon(
                          onPressed: _pickImages,
                          icon: const Icon(Icons.photo_library),
                          label: const Text('Gallery'),
                          style: ElevatedButton.styleFrom(
                            padding: const EdgeInsets.symmetric(vertical: 12),
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 24),

                  // The Grid View for Image Previews
                  Expanded(
                    child: _mediaPaths.isEmpty
                        ? const Center(
                            child: Text(
                              'No media selected yet.',
                              style: TextStyle(
                                color: Colors.grey,
                                fontSize: 16,
                              ),
                            ),
                          )
                        : GridView.builder(
                            gridDelegate:
                                const SliverGridDelegateWithFixedCrossAxisCount(
                                  crossAxisCount: 3, 
                                  crossAxisSpacing: 12, 
                                  mainAxisSpacing: 12, 
                                ),
                            itemCount: _mediaPaths.length,
                            itemBuilder: (context, index) {
                              return Stack(
                                children: [
                                  Positioned.fill(
                                    child: ClipRRect(
                                      borderRadius: BorderRadius.circular(12),
                                      child: Image.file(
                                        File(_mediaPaths[index]),
                                        fit: BoxFit.cover, 
                                      ),
                                    ),
                                  ),
                                  Positioned(
                                    top: 4,
                                    right: 4,
                                    child: GestureDetector(
                                      onTap: () => _removeImage(index),
                                      child: Container(
                                        padding: const EdgeInsets.all(4),
                                        decoration: const BoxDecoration(
                                          color: Colors.black54, 
                                          shape: BoxShape.circle,
                                        ),
                                        child: const Icon(
                                          Icons.close,
                                          size: 16,
                                          color: Colors.white,
                                        ),
                                      ),
                                    ),
                                  ),
                                ],
                              );
                            },
                          ),
                  ),

                  // The Submission Button
                  const SizedBox(height: 16),
                  ElevatedButton(
                    onPressed: state.isSubmitting
                        ? null
                        : () {
                            context.read<FeedbackBloc>().add(
                              SubmitFeedbackEvent(mediaPaths: _mediaPaths),
                            );
                          },
                    style: ElevatedButton.styleFrom(
                      padding: const EdgeInsets.symmetric(vertical: 16),
                    ),
                    child: state.isSubmitting
                        ? const CircularProgressIndicator(color: Colors.white)
                        : const Text(
                            'Submit Feedback',
                            style: TextStyle(fontSize: 16),
                          ),
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}