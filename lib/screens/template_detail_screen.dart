import 'dart:typed_data';
import 'dart:math';
import 'package:flutter/material.dart';
import 'package:cached_network_image/cached_network_image.dart';
import '../models/template_details.dart';
import '../services/api_service.dart';
import '../utils/base64_util.dart';
import '../widgets/error_widget.dart';
import '../widgets/no_data_widget.dart';

class TemplateDetailScreen extends StatefulWidget {
  const TemplateDetailScreen({super.key, required this.jsonLink});
  final String jsonLink;

  @override
  State<TemplateDetailScreen> createState() => _TemplateDetailScreenState();
}

class _TemplateDetailScreenState extends State<TemplateDetailScreen> {
  late Future<TemplateDetail> _futureDetail;

  @override
  void initState() {
    super.initState();
    if (!isImageOnly) _futureDetail = ApiService.fetchTemplateDetail(widget.jsonLink);
  }

  bool get isImageOnly {
    final url = widget.jsonLink.toLowerCase();
    return url.endsWith(".png") || url.endsWith(".jpg") || url.endsWith(".jpeg");
  }

  void _retry() {
    setState(() {
      if (!isImageOnly) _futureDetail = ApiService.fetchTemplateDetail(widget.jsonLink);
    });
  }

  Color _hexToColor(String hex) {
    hex = hex.replaceAll('#', '');
    if (hex.length == 6) hex = 'FF$hex';
    return Color(int.parse(hex, radix: 16));
  }

  TextAlign _getTextAlign(int? align) {
    switch (align) {
      case 1:
        return TextAlign.center;
      case 2:
        return TextAlign.right;
      default:
        return TextAlign.left;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Template Detail")),
      body: isImageOnly
          ? Center(
              child: CachedNetworkImage(
                imageUrl: widget.jsonLink,
                fit: BoxFit.contain,
                placeholder: (context, url) => const Center(child: CircularProgressIndicator()),
                errorWidget: (context, url, error) => buildErrorWidget("Failed to load image", _retry),
              ),
            )
          : FutureBuilder<TemplateDetail>(
              future: _futureDetail,
              builder: (context, snapshot) {
                if (snapshot.connectionState == ConnectionState.waiting) {
                  return const Center(child: CircularProgressIndicator());
                } else if (snapshot.hasError) {
                  return buildErrorWidget(snapshot.error.toString(), _retry);
                } else if (!snapshot.hasData || snapshot.data!.bkgBase64.isEmpty) {
                  return buildNoDataWidget("No background found");
                }

                final template = snapshot.data!;
                final Uint8List imgBytes = decodeBase64Image(template.bkgBase64);

                // Base design dimensions
                const designWidth = 1080.0;
                const designHeight = 1920.0;

                return Center(
                  child: AspectRatio(
                    aspectRatio: 9 / 16,
                    child: LayoutBuilder(
                      builder: (context, constraints) {
                        final width = constraints.maxWidth;
                        final height = constraints.maxHeight;

                        final scaleX = width / designWidth;
                        final scaleY = height / designHeight;

                        return Stack(
                          children: [
                            Positioned.fill(
                              child: Image.memory(imgBytes, fit: BoxFit.cover),
                            ),

                            ...template.textviews.map((tv) {
                              final left = tv.leftPercent / 100 * designWidth * scaleX;
                              final top = tv.topPercent / 100 * designHeight * scaleY;

                              final boxWidth = tv.width != null
                                  ? tv.width! / 100 * designWidth * scaleX
                                  : tv.content.length * (tv.size * (tv.scale ?? 1) * scaleX);
                              final boxHeight = tv.height != null
                                  ? tv.height! / 100 * designHeight * scaleY
                                  : tv.size * 1.2 * scaleY;

                              double positionedLeft;
                              switch (tv.align) {
                                case 1:
                                  positionedLeft = left - boxWidth / 2;
                                  break;
                                case 2:
                                  positionedLeft = left - boxWidth;
                                  break;
                                default:
                                  positionedLeft = left;
                              }

                              final textStyle = TextStyle(
                                fontSize: tv.size * (tv.scale ?? 1) * min(scaleX, scaleY),
                                fontFamily: tv.font.contains("Nunito") ? "Nunito" : null,
                                fontWeight: tv.style == 1 ? FontWeight.bold : FontWeight.normal,
                                color: _hexToColor(tv.color),
                              );

                              return Positioned(
                                left: positionedLeft,
                                top: top,
                                child: Transform.rotate(
                                  angle: tv.rotateAngle * pi / 180,
                                  alignment: Alignment.center,
                                  child: SizedBox(
                                    width: boxWidth,
                                    height: boxHeight,
                                    child: Text(
                                      tv.content,
                                      style: textStyle,
                                      textAlign: _getTextAlign(tv.align),
                                      maxLines: null,
                                      softWrap: true,
                                      overflow: TextOverflow.visible,
                                    ),
                                  ),
                                ),
                              );
                            }).toList(),
                          ],
                        );
                      },
                    ),
                  ),
                );
              },
            ),
    );
  }
}
