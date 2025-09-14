class TemplateDetail {
  TemplateDetail({
    required this.bkgBase64,
    required this.textviews,
  });

  factory TemplateDetail.fromJson(Map<String, dynamic> json) {
    final template = json['template'] as List<dynamic>?;

    if (template != null && template.isNotEmpty) {
      final first = template.first as Map<String, dynamic>;
      final bkgList = first['bkg'] as List<dynamic>? ?? [];
      final textList = first['textviews'] as List<dynamic>? ?? [];

      return TemplateDetail(
        bkgBase64: bkgList.isNotEmpty ? (bkgList.first['bkg'] ?? '') : '',
        textviews: textList.map((e) => TextView.fromJson(e)).toList(),
      );
    }

    return TemplateDetail(bkgBase64: '', textviews: []);
  }

  final String bkgBase64;
  final List<TextView> textviews;
}

class TextView {
  TextView({
    required this.content,
    required this.font,
    required this.size,
    required this.color,
    required this.leftPercent,
    required this.topPercent,
    required this.rotateAngle,
    this.align,
    this.scale,
    this.style,
    this.width,
    this.height,
  });

  factory TextView.fromJson(Map<String, dynamic> json) {
    return TextView(
      content: json['text'] ?? '',
      font: (json['font'] as String? ?? 'Arial')
          .split('/')
          .last
          .replaceAll(".ttf", ""),
      size: (json['size'] ?? 16).toDouble(),
      color: "#${json['text_fill'] ?? "000000"}",
      leftPercent: (json['left'] ?? 0).toDouble(),
      topPercent: (json['top'] ?? 0).toDouble(),
      rotateAngle: (json['rotate_angle'] ?? 0).toDouble(),
      align: json['align'],
      scale: (json['scale'] ?? 1).toDouble(),
      style: json['style'],
      width: (json['width'] != null) ? (json['width']).toDouble() : null,
      height: (json['height'] != null) ? (json['height']).toDouble() : null,
    );
  }

  final String color;
  final String content;
  final String font;
  final double leftPercent;
  final double topPercent;
  final double rotateAngle;
  final double size;

  final int? align;
  final double? scale;
  final int? style;
  final double? width;
  final double? height;
}
