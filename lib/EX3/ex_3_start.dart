import 'package:flutter/material.dart';

List<String> images = [
  "w4-s2/bird.jpg",
  "w4-s2/bird2.jpg",
  "w4-s2/insect.jpg",
  "w4-s2/girl.jpg",
  "w4-s2/man.jpg",
];

void main() => runApp(
  MaterialApp(
    debugShowCheckedModeBanner: false, // Why this line ? Can you explain it ?
    //Use it to remove the debug banner on the top right corner
    home: ButtonCard(),
  ),
);

class ButtonCard extends StatefulWidget {
  const ButtonCard({super.key});

  @override
  State<ButtonCard> createState() => _ButtonCardState();
}

class _ButtonCardState extends State<ButtonCard> {
  int currentImageIndex = 0;

  void nextImage() {
    setState(() {
      currentImageIndex++;
      if (currentImageIndex >= images.length) {
        currentImageIndex = 0;
      }
    });
  }

  void previousImage() {
    setState(() {
      currentImageIndex--;
      if (currentImageIndex < 0) {
        currentImageIndex = images.length - 1;
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.green[50],
      appBar: AppBar(
        backgroundColor: Colors.green[400],
        title: const Text('Image viewer'),

        actions: <Widget>[
          IconButton(
            icon: const Icon(Icons.navigate_before),
            tooltip: 'Go to the previous image',
            onPressed: previousImage,
          ),

          Padding(
            padding: const EdgeInsets.fromLTRB(0, 0, 50, 0),
            child: IconButton(
              icon: const Icon(Icons.navigate_next),
              tooltip: 'Go to the next image',
              onPressed: nextImage,
            ),
          ),
        ],
      ),
      body: Center(
        child: Image.asset(images[currentImageIndex]),
      ) 
    );
  }
}
