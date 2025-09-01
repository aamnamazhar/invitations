import 'dart:typed_data';
import 'package:flutter/material.dart';
import '../models/template_details.dart';
import '../services/api_service.dart';
import '../utils/base64_util.dart';
import '../widgets/error_widget.dart';
import '../widgets/no_data_widget.dart';
import 'package:cached_network_image/cached_network_image.dart';

class TemplateDetailScreen extends StatefulWidget {
  final String jsonLink;
  const TemplateDetailScreen({super.key, required this.jsonLink});

  @override
  State<TemplateDetailScreen> createState() => _TemplateDetailScreenState();
}

class _TemplateDetailScreenState extends State<TemplateDetailScreen> {
  late Future<TemplateDetail> _futureDetail;

  bool get isImageOnly {
    return widget.jsonLink.toLowerCase().endsWith(".png") ||
        widget.jsonLink.toLowerCase().endsWith(".jpg") ||
        widget.jsonLink.toLowerCase().endsWith(".jpeg");
  }

  @override
  void initState() {
    super.initState();
    if (!isImageOnly) {
      _futureDetail = ApiService.fetchTemplateDetail(widget.jsonLink);
    }
  }

  void _retry() {
    setState(() {
      if (!isImageOnly) {
        _futureDetail = ApiService.fetchTemplateDetail(widget.jsonLink);
      }
    });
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
                placeholder: (context, url) => const Center(
                  child: CircularProgressIndicator(),
                ),
                errorWidget: (context, url, error) {
                  return buildErrorWidget("Failed to load image", _retry);
                },
              ),
             )
          : FutureBuilder<TemplateDetail>(
              future: _futureDetail,
              builder: (context, snapshot) {
                if (snapshot.connectionState == ConnectionState.waiting) {
                  return const Center(child: CircularProgressIndicator());
                } else if (snapshot.hasError) {
                  return buildErrorWidget(snapshot.error.toString(), _retry);
                } else if (!snapshot.hasData ||
                    snapshot.data!.bkgBase64.isEmpty) {
                  return buildNoDataWidget("No background found");
                }

                Uint8List imgBytes =
                    decodeBase64Image(snapshot.data!.bkgBase64);
                return Center(
                  child: Container(
                    padding: const EdgeInsets.all(10),
                    child: Image.memory(imgBytes, fit: BoxFit.contain),
                  ),
                );
              },
            ),
    );
  }
}
