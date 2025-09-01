class TemplateDetail {
  final String bkgBase64;

  TemplateDetail({required this.bkgBase64});

  factory TemplateDetail.fromJson(Map<String, dynamic> json) {
    final template = json['template'] as List<dynamic>?;
    if (template != null && template.isNotEmpty) {
      final bkgList = template.first['bkg'] as List<dynamic>?;
      if (bkgList != null && bkgList.isNotEmpty) {
        return TemplateDetail(bkgBase64: bkgList.first['bkg'] ?? '');
      }
    }
    return TemplateDetail(bkgBase64: '');
  }
}
