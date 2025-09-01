import 'package:flutter/material.dart';
import '../models/template.dart';
import '../services/api_service.dart';
import '../widgets/error_widget.dart';
import '../widgets/no_data_widget.dart';
import 'template_detail_screen.dart';
import 'package:cached_network_image/cached_network_image.dart';

class TemplatesScreen extends StatefulWidget {
  final String url;
  const TemplatesScreen({super.key, required this.url});

  @override
  State<TemplatesScreen> createState() => _TemplatesScreenState();
}

class _TemplatesScreenState extends State<TemplatesScreen> {
  late Future<List<Template>> _futureTemplates;

  @override
  void initState() {
    super.initState();
    _futureTemplates = ApiService.fetchTemplates(widget.url);
  }

  void _retry() {
    setState(() {
      _futureTemplates = ApiService.fetchTemplates(widget.url);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Templates")),
      body: FutureBuilder<List<Template>>(
        future: _futureTemplates,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          } else if (snapshot.hasError) {
            return buildErrorWidget(snapshot.error.toString(), _retry);
          } else if (!snapshot.hasData || snapshot.data!.isEmpty) {
            return buildNoDataWidget("No templates found");
          }

          final templates = snapshot.data!;
          return GridView.builder(
            padding: const EdgeInsets.all(10),
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              mainAxisSpacing: 10,
              crossAxisSpacing: 10,
              childAspectRatio: 0.75,
            ),
            itemCount: templates.length,
            itemBuilder: (context, index) {
              final template = templates[index];
              return GestureDetector(
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) =>
                          TemplateDetailScreen(jsonLink: template.jsonLink),
                    ),
                  );
                },
                child: Card(
                  elevation: 4,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Column(
                    children: [
                      Expanded(
                        child: CachedNetworkImage(
                          imageUrl: template.thumbnail,
                          fit: BoxFit.cover,
                          width: double.infinity,
                          placeholder: (context, url) =>
                              Container(color: Colors.grey.shade300),
                          errorWidget: (context, url, error) =>
                              const Icon(Icons.error, color: Colors.red),
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.all(6.0),
                        child: Text(
                          template.name,
                          style: const TextStyle(
                              fontSize: 12, fontWeight: FontWeight.w400),
                          textAlign: TextAlign.center,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                    ],
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }
}
