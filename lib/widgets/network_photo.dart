import 'package:material_ui/material_ui.dart';

// An image from the internet. If it cannot load, an icon is shown
// instead, so the user never sees a red error box.
class NetworkPhoto extends StatelessWidget {
  final String url;
  final double? width;
  final double? height;

  const NetworkPhoto({super.key, required this.url, this.width, this.height});

  @override
  Widget build(BuildContext context) {
    return Image.network(
      url,
      width: width,
      height: height,
      fit: BoxFit.cover,
      errorBuilder: (context, error, stackTrace) => SizedBox(
        width: width,
        height: height,
        child: const Icon(Icons.broken_image),
      ),
    );
  }
}
