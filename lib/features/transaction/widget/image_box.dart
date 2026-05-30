import 'package:expensetrackerapp/features/transaction/providers/transaction_provider.dart';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'dart:io';

class ImageBox extends ConsumerStatefulWidget {
  final double widthCount;
  final double heightCount;
  bool isFirstBox = true;
  ImageBox({
    super.key,
    required this.widthCount,
    required this.heightCount,
    required this.isFirstBox,
  });

  @override
  ConsumerState<ImageBox> createState() => _ImageBoxState();
}

class _ImageBoxState extends ConsumerState<ImageBox> {
  @override
  Widget build(BuildContext context) {
    final firstChosenImage = ref.watch(firstImagePickerProvider);
    final secondChosenImage = ref.watch(secondImagePickerProvider);

    final chosenImage = widget.isFirstBox
        ? firstChosenImage
        : secondChosenImage;
    return GestureDetector(
      onTap: () async {
        var captureResult = await ImagePicker().pickImage(
          source: ImageSource.gallery,
        );
        if (captureResult != null) {
          if (widget.isFirstBox) {
            ref.read(firstImagePickerProvider.notifier).state = captureResult;
          } else {
            ref.read(secondImagePickerProvider.notifier).state = captureResult;
          }
        }
      },
      child: Stack(
        children: [
          Container(
            width: widget.widthCount,
            height: widget.heightCount,
            decoration: BoxDecoration(border: Border.all(color: Colors.black)),
            child: chosenImage == null
                ? Center(child: Icon(Icons.add, color: Colors.orange))
                : Image.file(File(chosenImage.path)),
          ),
          if (chosenImage != null)
            Positioned(
              child: GestureDetector(
                onTap: () {
                  if (widget.isFirstBox) {
                    ref.read(firstImagePickerProvider.notifier).state = null;
                  } else {
                    ref.read(secondImagePickerProvider.notifier).state = null;
                  }
                },
                child: Container(child: Icon(Icons.cancel, color: Colors.red)),
              ),
            ),
        ],
      ),
    );
  }
}
