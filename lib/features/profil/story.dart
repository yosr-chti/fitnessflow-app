import 'package:flutter/material.dart';

void main() {
  runApp(const SocialMateApp());
}

class SocialMateApp extends StatelessWidget {
  const SocialMateApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Social Mate',
      theme: ThemeData(
        primaryColor: const Color(0xFF4A6FFF),
        colorScheme: ColorScheme.fromSwatch(
          primarySwatch: Colors.blue,
          backgroundColor: Colors.white,
        ),
        fontFamily: 'Inter',
        useMaterial3: true,
      ),
      home: const MainScreen(),
      debugShowCheckedModeBanner: false,
    );
  }
}

class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  // Common placeholder image URL as per instructions
  static const String _placeholderImageUrl = 'https://www.gstatic.com/flutter-onestack-prototype/genui/example_1.jpg';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Social Mate'),
        actions: [
          IconButton(
            icon: const Icon(Icons.add_a_photo), // Changed icon to reflect photo upload
            onPressed: () => _showAddStoryModal(context),
          ),
        ],
      ),
      body: Column(
        children: [
          _buildStoryHeader(),
          Expanded(
            child: ListView(
              children: <Widget>[
                _buildStoryItem('Kriston Watshon', 'Just posted a picture', '2h ago', _placeholderImageUrl),
                _buildStoryItem('Jone Smith', 'Finished workout!', '4h ago', _placeholderImageUrl),
                _buildStoryItem('Ryan Miller', 'New hiking pic', '5h ago', _placeholderImageUrl),
                _buildStoryItem('Emma Lee', 'Had an awesome meal', '6h ago', _placeholderImageUrl),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildStoryHeader() {
    return Container(
      padding: const EdgeInsets.all(15),
      color: Colors.blue[50],
      child: Row(
        children: <Widget>[
          CircleAvatar(
            radius: 25,
            backgroundColor: Colors.grey[300],
            child: IconButton(
              icon: const Icon(Icons.add_a_photo), // Changed icon to reflect photo upload
              onPressed: () => _showAddStoryModal(context),
              color: Colors.white,
            ),
          ),
          const SizedBox(width: 10),
          const Expanded(
            child: TextField( // Retained for general "what's on your mind", separate from photo upload
              decoration: InputDecoration(
                hintText: 'What\'s on your mind?',
                border: InputBorder.none,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildStoryItem(String name, String activity, String time, String imageUrl) {
    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      padding: const EdgeInsets.all(15),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: Colors.grey.shade200),
        boxShadow: [
          BoxShadow(color: Colors.grey.withOpacity(0.1), blurRadius: 10, offset: const Offset(0, 5)),
        ],
      ),
      child: Row(
        children: <Widget>[
          CircleAvatar(
            radius: 25,
            backgroundImage: NetworkImage(imageUrl),
          ),
          const SizedBox(width: 15),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                Text(name, style: const TextStyle(fontWeight: FontWeight.bold)),
                const SizedBox(height: 5),
                Text(activity),
                const SizedBox(height: 5),
                Text(time, style: TextStyle(color: Colors.grey[600], fontSize: 12)),
              ],
            ),
          ),
        ],
      ),
    );
  }

  void _showAddStoryModal(BuildContext context) {
    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true, // Allow the modal to adjust its height if content grows
      builder: (BuildContext context) {
        return const AddStoryModal(); // Use the new StatefulWidget for photo story upload
      },
    );
  }
}

class AddStoryModal extends StatefulWidget {
  const AddStoryModal({super.key});

  @override
  State<AddStoryModal> createState() => _AddStoryModalState();
}

class _AddStoryModalState extends State<AddStoryModal> {
  bool _imageSelected = false;
  static const String _placeholderImageUrl = 'https://www.gstatic.com/flutter-onestack-prototype/genui/example_1.jpg';

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(25),
      child: Column(
        mainAxisSize: MainAxisSize.min, // Ensure the column takes up minimum space
        children: <Widget>[
          const Text(
            'Share a Photo Story',
            style: TextStyle(fontSize: 22, fontWeight: FontWeight.w700),
          ),
          const SizedBox(height: 20),
          _imageSelected
              ? Container(
                  height: 200,
                  width: double.infinity,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(15),
                    color: Colors.grey[200],
                  ),
                  clipBehavior: Clip.antiAlias, // Clip the image to the rounded corners
                  child: Image.network(
                    _placeholderImageUrl,
                    fit: BoxFit.cover,
                    loadingBuilder: (BuildContext context, Widget child, ImageChunkEvent? loadingProgress) {
                      if (loadingProgress == null) return child;
                      return Center(
                        child: CircularProgressIndicator(
                          value: loadingProgress.expectedTotalBytes != null
                              ? loadingProgress.cumulativeBytesLoaded / loadingProgress.expectedTotalBytes!
                              : null,
                        ),
                      );
                    },
                    errorBuilder: (context, error, stackTrace) =>
                        const Center(child: Icon(Icons.broken_image, size: 50, color: Colors.grey)),
                  ),
                )
              : OutlinedButton.icon(
                  onPressed: () {
                    // In a real application, this would open an image picker.
                    // For this exercise, we simulate selection.
                    setState(() {
                      _imageSelected = true;
                    });
                  },
                  icon: const Icon(Icons.add_a_photo),
                  label: const Text('Tap to Select Photo'),
                  style: OutlinedButton.styleFrom(
                    minimumSize: const Size(double.infinity, 200), // Larger button for selection area
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
                    side: BorderSide(color: Theme.of(context).primaryColor, width: 2),
                    padding: const EdgeInsets.all(16.0),
                    textStyle: const TextStyle(fontSize: 18),
                  ),
                ),
          const SizedBox(height: 20),
          ElevatedButton(
            onPressed: _imageSelected
                ? () {
                    // This button would trigger the actual photo upload process.
                    // For now, it simply closes the modal.
                    Navigator.pop(context);
                  }
                : null, // Button is disabled until an image is "selected"
            style: ElevatedButton.styleFrom(
              minimumSize: const Size(double.infinity, 55),
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
            ),
            child: const Text('Upload Story', style: TextStyle(fontWeight: FontWeight.w600)),
          ),
        ],
      ),
    );
  }
}

