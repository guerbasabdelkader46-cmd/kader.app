import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() => runApp(const ProcessEngineeringLabApp());

class ProcessEngineeringLabApp extends StatefulWidget {
  const ProcessEngineeringLabApp({super.key});

  @override
  State<ProcessEngineeringLabApp> createState() => _ProcessEngineeringLabAppState();
}

class _ProcessEngineeringLabAppState extends State<ProcessEngineeringLabApp> {
  String _currentLang = 'ar';

  @override
  void initState() {
    super.initState();
    _loadSavedLanguage();
  }

  Future<void> _loadSavedLanguage() async {
    final prefs = await SharedPreferences.getInstance();
    setState(() {
      _currentLang = prefs.getString('app_lang') ?? 'ar';
    });
  }

  Future<void> _changeLanguage(String lang) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('app_lang', lang);
    setState(() {
      _currentLang = lang;
    });
  }

  @override
  Widget build(BuildContext context) {
    final bool isArabic = _currentLang == 'ar';
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Génie des Procédés - ISO 9001',
      theme: ThemeData(
        primarySwatch: Colors.lightBlue,
        scaffoldBackgroundColor: Colors.lightBlue.shade50,
        appBarTheme: AppBarTheme(
          backgroundColor: Colors.lightBlue.shade700,
          foregroundColor: Colors.white,
          centerTitle: true,
          elevation: 3,
        ),
        useMaterial3: true,
      ),
      home: Directionality(
        textDirection: isArabic ? TextDirection.rtl : TextDirection.ltr,
        child: MainLabPresentation(
          currentLang: _currentLang,
          onLanguageChanged: _changeLanguage,
        ),
      ),
    );
  }
}

class AppTranslations {
  static String t(String key, String lang) {
    const Map<String, Map<String, String>> dictionary = {
      'app_title': {
        'ar': 'مخابر هندسة الطرائق - ISO 9001',
        'fr': 'Labos Génie des Procédés - ISO 9001',
        'en': 'Process Engineering Labs - ISO 9001',
      },
      'drawer_title': {
        'ar': 'فهرس مخابر هندسة الطرائق',
        'fr': 'Index des Laboratoires GP',
        'en': 'Process Eng. Labs Index',
      },
      'search_hint': {
        'ar': 'ابحث عن مادة، آلة، مخبر أو وثيقة...',
        'fr': 'Rechercher produit, appareil, labo...',
        'en': 'Search chemical, instrument, lab...',
      },
      'no_results': {
        'ar': 'لا توجد نتائج مطابقة لبحثك.',
        'fr': 'Aucun résultat trouvé.',
        'en': 'No matching results found.',
      },
      'slide': {'ar': 'الشريحة', 'fr': 'Diapositive', 'en': 'Slide'},
      'of': {'ar': 'من', 'fr': 'sur', 'en': 'of'},
      'docs_count': {
        'ar': 'عدد الوثائق والسجلات المدرجة:',
        'fr': 'Nombre de documents enregistrés :',
        'en': 'Registered documents count:',
      },
      'enter_section': {
        'ar': 'الولوج للقسم وإدارة الوثائق',
        'fr': 'Accéder et gérer les documents',
        'en': 'Access & Manage Documents',
      },
      'prev': {'ar': 'السابق', 'fr': 'Précédent', 'en': 'Previous'},
      'next': {'ar': 'التالي', 'fr': 'Suivant', 'en': 'Next'},
      'swipe_hint': {
        'ar': 'اسحب للتنقل بين الشرائح',
        'fr': 'Glissez pour naviguer',
        'en': 'Swipe to navigate slides',
      },
      'add_doc': {
        'ar': 'إضافة وثيقة / ملف',
        'fr': 'Ajouter document / fichier',
        'en': 'Add Document / File',
      },
      'attach_file': {
        'ar': 'إرفاق ملف (Télécharger)',
        'fr': 'Joindre un fichier',
        'en': 'Upload File',
      },
      'copy': {'ar': 'نسخ', 'fr': 'Copier', 'en': 'Copy'},
      'print': {'ar': 'طباعة', 'fr': 'Imprimer', 'en': 'Print'},
      'edit': {'ar': 'تعديل', 'fr': 'Modifier', 'en': 'Edit'},
      'delete': {'ar': 'حذف', 'fr': 'Supprimer', 'en': 'Delete'},
      'save': {'ar': 'حفظ', 'fr': 'Enregistrer', 'en': 'Save'},
      'cancel': {'ar': 'إلغاء', 'fr': 'Annuler', 'en': 'Cancel'},
      'saved_msg': {
        'ar': 'تم الحفظ في ذاكرة الجهاز بنجاح!',
        'fr': 'Enregistré dans la mémoire avec succès !',
        'en': 'Saved to device storage successfully!',
      },
      'copied_msg': {
        'ar': 'تم نسخ بيانات الوثيقة بنجاح!',
        'fr': 'Données copiées avec succès !',
        'en': 'Document data copied successfully!',
      },
      'print_title': {
        'ar': 'معاينة الطباعة - ISO 9001',
        'fr': 'Aperçu avant impression - ISO 9001',
        'en': 'Print Preview - ISO 9001',
      },
      'confirm_print': {
        'ar': 'تأكيد الطباعة',
        'fr': 'Confirmer l\'impression',
        'en': 'Confirm Print',
      },
      'edit_section': {
        'ar': 'تعديل تسمية ومحتوى القسم',
        'fr': 'Modifier le titre et le contenu',
        'en': 'Edit Section Title & Content',
      },
    };
    return dictionary[key]?[lang] ?? key;
  }
}

class LabDocumentItem {
  Map<String, String> title;
  Map<String, String> subtitle;
  Map<String, String> details;
  String attachedFile;

  LabDocumentItem({
    required this.title,
    required this.subtitle,
    required this.details,
    this.attachedFile = 'Document_ISO9001.pdf',
  });

  Map<String, dynamic> toJson() => {
        'title': title,
        'subtitle': subtitle,
        'details': details,
        'attachedFile': attachedFile,
      };

  factory LabDocumentItem.fromJson(Map<String, dynamic> json) => LabDocumentItem(
        title: Map<String, String>.from(json['title']),
        subtitle: Map<String, String>.from(json['subtitle']),
        details: Map<String, String>.from(json['details']),
        attachedFile: json['attachedFile'] ?? 'Document_ISO9001.pdf',
      );
}

class LabSection {
  String id;
  Map<String, String> title;
  Map<String, String> subtitle;
  Map<String, String> category;
  int iconCode;
  List<LabDocumentItem> items;

  LabSection({
    required this.id,
    required this.title,
    required this.subtitle,
    required this.category,
    required this.iconCode,
    required this.items,
  });

  IconData get icon => IconData(iconCode, fontFamily: 'MaterialIcons');

  Map<String, dynamic> toJson() => {
        'id': id,
        'title': title,
        'subtitle': subtitle,
        'category': category,
        'iconCode': iconCode,
        'items': items.map((e) => e.toJson()).toList(),
      };

  factory LabSection.fromJson(Map<String, dynamic> json) => LabSection(
        id: json['id'],
        title: Map<String, String>.from(json['title']),
        subtitle: Map<String, String>.from(json['subtitle']),
        category: Map<String, String>.from(json['category']),
        iconCode: json['iconCode'],
        items: (json['items'] as List).map((e) => LabDocumentItem.fromJson(e)).toList(),
      );
}

class MainLabPresentation extends StatefulWidget {
  final String currentLang;
  final Function(String) onLanguageChanged;

  const MainLabPresentation({
    super.key,
    required this.currentLang,
    required this.onLanguageChanged,
  });

  @override
  State<MainLabPresentation> createState() => _MainLabPresentationState();
}

class _MainLabPresentationState extends State<MainLabPresentation> {
  final PageController _pageController = PageController();
  int _currentPage = 0;
  List<LabSection> _sections = [];
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _loadDataFromStorage();
  }

  // تحميل البيانات المحفوظة من ذاكرة الجهاز أو تهيئة البيانات الافتراضية
  Future<void> _loadDataFromStorage() async {
    final prefs = await SharedPreferences.getInstance();
    final String? savedJson = prefs.getString('lab_gp_iso9001_data');

    if (savedJson != null && savedJson.isNotEmpty) {
      final List<dynamic> decoded = jsonDecode(savedJson);
      setState(() {
        _sections = decoded.map((e) => LabSection.fromJson(e)).toList();
        _isLoading = false;
      });
    } else {
      _sections = _getDefaultSections();
      await _saveDataToStorage();
      setState(() {
        _isLoading = false;
      });
    }
  }

  // حفظ جميع التعديلات والوثائق في ذاكرة الجهاز الدائمة
  Future<void> _saveDataToStorage() async {
    final prefs = await SharedPreferences.getInstance();
    final String encoded = jsonEncode(_sections.map((e) => e.toJson()).toList());
    await prefs.setString('lab_gp_iso9001_data', encoded);
  }

  List<LabSection> _getDefaultSections() {
    return [
      LabSection(
        id: 'home',
        title: {
          'ar': 'الصفحة الرئيسية للمخابر',
          'fr': 'Accueil - Laboratoires Génie des Procédés',
          'en': 'Home - Process Engineering Labs',
        },
        subtitle: {
          'ar': 'منظومة تسيير مخابر هندسة الطرائق وفق معيار ISO 9001',
          'fr': 'Système de Management de la Qualité ISO 9001',
          'en': 'Quality Management System ISO 9001',
        },
        category: {'ar': 'الإدارة العامة', 'fr': 'Direction', 'en': 'Management'},
        iconCode: Icons.science.codePoint,
        items: [
          LabDocumentItem(
            title: {
              'ar': 'دليل الجودة للمخبر (MQ-GP-01)',
              'fr': 'Manuel Qualité du Laboratoire (MQ-GP-01)',
              'en': 'Laboratory Quality Manual (MQ-GP-01)',
            },
            subtitle: {
              'ar': 'مطابق للمواصفة الدولية ISO 9001:2015',
              'fr': 'Conforme à la norme ISO 9001:2015',
              'en': 'Compliant with ISO 9001:2015 Standard',
            },
            details: {
              'ar': 'الالتزام بالمعايير الدولية للسلامة ودقة التحاليل المخبرية.',
              'fr': 'Engagement envers les normes internationales de sécurité et de précision.',
              'en': 'Commitment to international safety standards and analytical accuracy.',
            },
            attachedFile: 'Manuel_Qualite_ISO9001.pdf',
          ),
        ],
      ),
      LabSection(
        id: 'engineers',
