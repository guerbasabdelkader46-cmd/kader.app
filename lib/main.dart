import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

void main() => runApp(const ProcessEngineeringLabApp());

class ProcessEngineeringLabApp extends StatefulWidget {
  const ProcessEngineeringLabApp({super.key});

  @override
  State<ProcessEngineeringLabApp> createState() => _ProcessEngineeringLabAppState();
}

class _ProcessEngineeringLabAppState extends State<ProcessEngineeringLabApp> {
  // اللغة الافتراضية: 'ar' للعربية، 'fr' للفرنسية، 'en' للإنجليزية
  String _currentLang = 'ar';

  void _changeLanguage(String lang) {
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

// قاموس الترجمة المعتمد في مخابر هندسة الطرائق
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
      'save': {'ar': 'حفظ', 'fr': 'Enregistrer', 'en': 'Save'},
      'cancel': {'ar': 'إلغاء', 'fr': 'Annuler', 'en': 'Cancel'},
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

// نموذج الوثيقة متعددة اللغات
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
}

// نموذج القسم (الشريحة) متعدد اللغات
class LabSection {
  Map<String, String> title;
  Map<String, String> subtitle;
  Map<String, String> category;
  IconData icon;
  List<LabDocumentItem> items;

  LabSection({
    required this.title,
    required this.subtitle,
    required this.category,
    required this.icon,
    required this.items,
  });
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
  late List<LabSection> _sections;

  @override
  void initState() {
    super.initState();
    _sections = [
      LabSection(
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
        icon: Icons.science,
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
        title: {
          'ar': 'فضاء المهندسين (ISO 9001)',
          'fr': 'Espace Ingénieurs (ISO 9001)',
          'en': 'Engineers Space (ISO 9001)',
        },
        subtitle: {
          'ar': 'التأطير التقني، الوثائق، الإيميلات والملاحظات',
          'fr': 'Encadrement technique, documents, emails et notes',
          'en': 'Technical supervision, documents, emails & notes',
        },
        category: {'ar': 'المهندسون', 'fr': 'Ingénieurs', 'en': 'Engineers'},
        icon: Icons.engineering,
        items: [
          LabDocumentItem(
            title: {
              'ar': 'م. بن علي محمد - مهندس رئيسي للمخابر',
              'fr': 'Ing. Benali Mohamed - Ingénieur Principal',
              'en': 'Eng. Benali Mohamed - Senior Lab Engineer',
            },
            subtitle: {
              'ar': 'البريد: m.benali@univ-laghouat.dz',
              'fr': 'Email : m.benali@univ-laghouat.dz',
              'en': 'Email: m.benali@univ-laghouat.dz',
            },
            details: {
              'ar': 'المسؤول عن معايرة الأجهزة وتطبيق إجراءات ISO 9001 في المخبر 01 و 02.',
              'fr': 'Responsable de l\'étalonnage et des procédures ISO 9001 (Labo 01 & 02).',
              'en': 'Responsible for equipment calibration and ISO 9001 procedures (Lab 01 & 02).',
            },
            attachedFile: 'Fiche_Poste_Ingenieur_ISO9001.pdf',
          ),
        ],
      ),
      LabSection(
        title: {
          'ar': 'فضاء الأساتذة والأعمال التطبيقية (TP)',
          'fr': 'Espace Enseignants & Travaux Pratiques (TP)',
          'en': 'Professors & Practical Works (TP) Space',
        },
        subtitle: {
          'ar': 'برامج الأعمال التطبيقية والوثائق البيداغوجية',
          'fr': 'Programmes des TP et documents pédagogiques',
          'en': 'Practical work programs & pedagogical documents',
        },
        category: {'ar': 'الأساتذة', 'fr': 'Enseignants', 'en': 'Professors'},
        icon: Icons.school,
        items: [
          LabDocumentItem(
            title: {
              'ar': 'د. قاسمي سارة - أستاذة محاضرة',
              'fr': 'Dr. Kacemi Sara - Maître de Conférences',
              'en': 'Dr. Kacemi Sara - Associate Professor',
            },
            subtitle: {
              'ar': 'المقياس: عمليات الفصل والانتقال الكتلي',
              'fr': 'Module : Opérations de Séparation et Transfert de Matière',
              'en': 'Course: Separation Processes & Mass Transfer',
            },
            details: {
              'ar': 'دليل الأعمال التطبيقية للسنة الثالثة ليسانس هندسة الطرائق.',
              'fr': 'Polycopié des TP - 3ème année Licence Génie des Procédés.',
              'en': 'Lab manual for 3rd year BSc in Process Engineering.',
            },
            attachedFile: 'Polycopie_TP_Separation.pdf',
          ),
        ],
      ),
      LabSection(
        title: {
          'ar': 'المخابر (Labo 01 - 07 & Labo PFE)',
          'fr': 'Les Laboratoires (Labo 01 - 07 & PFE)',
          'en': 'Laboratories (Lab 01 - 07 & PFE)',
        },
        subtitle: {
          'ar': 'Labo 01, 02, 03, 04, 05, 06, 07, Labo PFE',
          'fr': 'Salles de TP 01 à 07 et Laboratoire PFE',
          'en': 'Labs 01 to 07 and Graduation Projects Lab (PFE)',
        },
