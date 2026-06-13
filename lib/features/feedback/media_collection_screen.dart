import 'dart:io'; // REQUIRED for displaying File images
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

  Future<void> _pickImages() async {
    // pickMultiImage allows the user to select several photos from their gallery
    final List<XFile> images = await _picker.pickMultiImage();

    if (images.isNotEmpty) {
      setState(() {
        // Add all the newly selected image paths to our existing list
        _mediaPaths.addAll(images.map((image) => image.path));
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
                  ElevatedButton.icon(
                    onPressed: _pickImages,
                    icon: const Icon(Icons.add_photo_alternate),
                    label: const Text('Pick Image from Gallery'),
                  ),
                  const SizedBox(height: 24),

                  // UPDATED: Modern Grid View for Image Previews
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
                                  crossAxisCount: 3, // 3 tiles per row
                                  crossAxisSpacing: 12, // Horizontal spacing
                                  mainAxisSpacing: 12, // Vertical spacing
                                ),
                            itemCount: _mediaPaths.length,
                            itemBuilder: (context, index) {
                              return Stack(
                                children: [
                                  // 1. The Image Preview
                                  Positioned.fill(
                                    child: ClipRRect(
                                      borderRadius: BorderRadius.circular(12),
                                      child: Image.file(
                                        File(_mediaPaths[index]),
                                        fit: BoxFit
                                            .cover, // Fills the box cleanly
                                      ),
                                    ),
                                  ),

                                  // 2. The Remove 'X' Button
                                  Positioned(
                                    top: 4,
                                    right: 4,
                                    child: GestureDetector(
                                      onTap: () => _removeImage(index),
                                      child: Container(
                                        padding: const EdgeInsets.all(4),
                                        decoration: const BoxDecoration(
                                          color: Colors
                                              .black54, // Semi-transparent black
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
                            // Now we actually pass the media paths to the BLoC!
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
