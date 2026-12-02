import 'package:flutter/material.dart';

import '../../core/design_system.dart';

/// Which of the two reference lists is visible.
enum HomeworkMode { homework, classwork }

/// Status of one homework assignment. Mirrors the reference's `status` values.
enum HomeworkTaskStatus { pending, submitted, evaluated }

/// The four reference status filters.
enum HomeworkStatusFilter { all, pending, submitted, evaluated }

/// Fixed colours for one subject/status badge pair. These are literal Tailwind
/// values from the supplied HTML and are deliberately not themeable — the
/// prototype's theme engine only recolours the `--theme-*` custom properties.
@immutable
class HomeworkVisual {
  const HomeworkVisual({
    required this.subjectForeground,
    required this.subjectBackground,
    required this.iconBackground,
    required this.iconBorder,
    required this.iconForeground,
    required this.statusForeground,
    required this.statusBackground,
    required this.statusBorder,
    required this.accent,
    required this.icon,
    required this.statusIcon,
  });

  final Color subjectForeground;
  final Color subjectBackground;
  final Color iconBackground;
  final Color iconBorder;
  final Color iconForeground;
  final Color statusForeground;
  final Color statusBackground;
  final Color statusBorder;
  final Color accent;
  final IconData icon;
  final IconData statusIcon;
}

/// One homework assignment. Every visible string is transcribed from the
/// reference's `scheduleDatabase` object — no backend data is invented.
@immutable
class HomeworkTask {
  const HomeworkTask({
    required this.id,
    required this.subject,
    required this.title,
    required this.status,
    required this.statusText,
    required this.description,
    required this.teacher,
    required this.metaRight,
    required this.actionText,
    required this.actionIcon,
    required this.instructions,
    required this.visual,
    this.teacherRemark,
    this.attachmentName,
  });

  final String id;
  final String subject;
  final String title;
  final HomeworkTaskStatus status;
  final String statusText;
  final String description;
  final String teacher;
  final String metaRight;
  final String actionText;
  final IconData actionIcon;
  final String instructions;
  final HomeworkVisual visual;
  final String? teacherRemark;
  final String? attachmentName;

  /// The reference's `simulateSubmit()` mutates the task's status in memory.
  /// This immutable counterpart keeps the subject identity and only swaps the
  /// status role to the reference's submitted blue badge.
  HomeworkTask asSubmitted() {
    return HomeworkTask(
      id: id,
      subject: subject,
      title: title,
      status: HomeworkTaskStatus.submitted,
      statusText: 'Submitted',
      description: description,
      teacher: teacher,
      metaRight: metaRight,
      actionText: 'Review File',
      actionIcon: Icons.chevron_right,
      instructions: instructions,
      teacherRemark: teacherRemark,
      attachmentName: attachmentName,
      visual: HomeworkVisual(
        subjectForeground: visual.subjectForeground,
        subjectBackground: visual.subjectBackground,
        iconBackground: visual.iconBackground,
        iconBorder: visual.iconBorder,
        iconForeground: visual.iconForeground,
        statusForeground: StitchColors.blue700,
        statusBackground: StitchColors.blue50,
        statusBorder: StitchColors.homeworkBlue200,
        accent: StitchColors.homeworkBlue500,
        icon: visual.icon,
        statusIcon: Icons.check_circle_outline,
      ),
    );
  }
}

/// One daily classwork board entry.
@immutable
class ClassworkItem {
  const ClassworkItem({
    required this.subject,
    required this.subjectForeground,
    required this.subjectBackground,
    required this.time,
    required this.title,
    required this.description,
    required this.attachment,
  });

  final String subject;
  final Color subjectForeground;
  final Color subjectBackground;
  final String time;
  final String title;
  final String description;
  final String attachment;
}

/// All content for one date in the 15–21 November 2026 strip.
@immutable
class HomeworkDay {
  const HomeworkDay({
    required this.day,
    required this.dateStr,
    required this.isToday,
    required this.homework,
    required this.classwork,
  });

  final int day;
  final String dateStr;
  final bool isToday;
  final List<HomeworkTask> homework;
  final List<ClassworkItem> classwork;
}

abstract final class HomeworkData {
  static const int initialDay = 19;
  static const List<int> dayOrder = [15, 16, 17, 18, 19, 20, 21];

  static const String classLabel = 'Class 10';
  static const String sectionLabel = 'Section A';
  static const String studentName = 'Bivek Don';

  static const List<(HomeworkStatusFilter key, String label)> filters = [
    (HomeworkStatusFilter.all, 'All'),
    (HomeworkStatusFilter.pending, 'Pending'),
    (HomeworkStatusFilter.submitted, 'Submitted'),
    (HomeworkStatusFilter.evaluated, 'Evaluated'),
  ];

  static String filterLabel(HomeworkStatusFilter filter) => switch (filter) {
    HomeworkStatusFilter.all => 'all',
    HomeworkStatusFilter.pending => 'pending',
    HomeworkStatusFilter.submitted => 'submitted',
    HomeworkStatusFilter.evaluated => 'evaluated',
  };

  static const Map<int, HomeworkDay> days = {
    15: HomeworkDay(
      day: 15,
      dateStr: 'Sunday, Nov 15, 2026',
      isToday: false,
      homework: [
        HomeworkTask(
          id: 'sun_math',
          subject: 'Mathematics',
          title: 'Arithmetic Progression - Unit Practice',
          status: HomeworkTaskStatus.evaluated,
          statusText: 'A+ (92/100)',
          description: 'Find the nth term and sum of first 20 terms for arithmetic sequences.',
          teacher: 'Mr. B. R. Sharma',
          metaRight: 'Checked Nov 16',
          actionText: 'View Feedback',
          actionIcon: Icons.chevron_right,
          instructions: 'Write step by step solutions for questions 1 to 10 in Exercise 5.1.',
          teacherRemark:
              'Flawless calculation in series sums! Keep up the precision.',
          visual: _mathEvaluated,
        ),
        HomeworkTask(
          id: 'sun_sci',
          subject: 'Science (Biology)',
          title: 'Human Circulatory System Diagrams',
          status: HomeworkTaskStatus.submitted,
          statusText: 'Submitted',
          description:
              'Neatly draw and label chambers of human heart with valves.',
          teacher: 'Mrs. R. Tuladhar',
          metaRight: 'Submitted Nov 15',
          actionText: 'Review File',
          actionIcon: Icons.chevron_right,
          instructions: 'Use sharp 2B pencils for boundary labeling. Explain oxygenated blood flow.',
          visual: _biologySubmitted,
        ),
      ],
      classwork: [
        ClassworkItem(
          subject: 'Science (Biology) • Period 1',
          subjectForeground: StitchColors.emerald700,
          subjectBackground: StitchColors.emerald50,
          time: 'Sunday, 10:00 AM',
          title: 'Double Circulation in Mammals',
          description:
              'Explanation of pulmonary and systemic circulation pathways.',
          attachment: '2 Board Photos',
        ),
      ],
    ),
    16: HomeworkDay(
      day: 16,
      dateStr: 'Monday, Nov 16, 2026',
      isToday: false,
      homework: [
        HomeworkTask(
          id: 'mon_eng',
          subject: 'English Literature',
          title: 'Formal Letter to Municipality Ward Office',
          status: HomeworkTaskStatus.evaluated,
          statusText: 'A+ (96/100)',
          description: 'Draft an official application demanding road repairs & drainage fixing in Ward 4.',
          teacher: 'Mrs. S. Koirala',
          metaRight: 'Evaluated',
          actionText: 'View Feedback',
          actionIcon: Icons.chevron_right,
          instructions: 'Observe formal SEE format: sender address, designation, polite subject, clear problem points.',
          teacherRemark: 'Outstanding formal vocabulary, respectful tone, and correct official formatting!',
          visual: _englishEvaluated,
        ),
      ],
      classwork: [
        ClassworkItem(
          subject: 'English • Period 3',
          subjectForeground: StitchColors.homeworkRose700,
          subjectBackground: StitchColors.rose50,
          time: 'Monday, 11:30 AM',
          title: 'Official Letter Writing Formats & Rubric',
          description:
              'Discussion on conventions of letters of complaint and request.',
          attachment: 'Sample Format PDF',
        ),
      ],
    ),
    17: HomeworkDay(
      day: 17,
      dateStr: 'Tuesday, Nov 17, 2026',
      isToday: false,
      homework: [
        HomeworkTask(
          id: 'tue_acc',
          subject: 'Accountancy',
          title: 'Journal Entries for Cash Transactions',
          status: HomeworkTaskStatus.evaluated,
          statusText: 'Graded (48/50)',
          description: 'Journalize 15 transactions including discount allowed and received.',
          teacher: 'Mr. P. B. Basnet',
          metaRight: 'Evaluated',
          actionText: 'View Feedback',
          actionIcon: Icons.chevron_right,
          instructions: 'Make sure debit equals credit and narration is written under each entry.',
          teacherRemark: 'Very clean ledger columns. Double check compound entry narration.',
          visual: _accountancyEvaluated,
        ),
        HomeworkTask(
          id: 'tue_hpe',
          subject: 'Health & Population',
          title: 'Demographic Factors Assignment',
          status: HomeworkTaskStatus.submitted,
          statusText: 'Submitted',
          description: 'Analyze birth rate, death rate, and migration statistics in Nepal census 2078.',
          teacher: 'Mrs. K. Shrestha',
          metaRight: 'Submitted Nov 17',
          actionText: 'Review Submission',
          actionIcon: Icons.chevron_right,
          instructions: 'Include demographic pyramid for age distribution and write two analytical points.',
          visual: _healthSubmitted,
        ),
      ],
      classwork: [
        ClassworkItem(
          subject: 'Accountancy • Period 2',
          subjectForeground: StitchColors.homeworkCyan700,
          subjectBackground: StitchColors.homeworkCyan50,
          time: 'Tuesday, 10:15 AM',
          title: 'Double Entry Principle & Rule of Golden Accounting',
          description:
              'Practiced personal, real, and nominal accounts classification.',
          attachment: 'Class Notes',
        ),
      ],
    ),
    18: HomeworkDay(
      day: 18,
      dateStr: 'Wednesday, Nov 18, 2026',
      isToday: false,
      homework: [
        HomeworkTask(
          id: 'wed_math',
          subject: 'Compulsory Math',
          title: 'Trigonometric Identities Exercise 7.3',
          status: HomeworkTaskStatus.evaluated,
          statusText: '90/100',
          description: 'Prove trigonometric identities involving sin, cos, and compound transformations.',
          teacher: 'Mr. B. R. Sharma',
          metaRight: 'Evaluated',
          actionText: 'View Feedback',
          actionIcon: Icons.chevron_right,
          instructions: 'Demonstrate LHS to RHS transitions without skipping rationalization steps.',
          teacherRemark: 'Great algebraic manipulation on problem 14! One minor sign error in #9.',
          visual: _mathEvaluated,
        ),
        HomeworkTask(
          id: 'wed_sci',
          subject: 'Science (Chemistry)',
          title: 'Balancing Chemical Equations Worksheet',
          status: HomeworkTaskStatus.evaluated,
          statusText: 'A (88/100)',
          description: 'Balance redox and precipitation reactions using hit and trial method.',
          teacher: 'Dr. K. Acharya',
          metaRight: 'Evaluated',
          actionText: 'View Feedback',
          actionIcon: Icons.chevron_right,
          instructions: 'Indicate state of matter (s, l, g, aq) and reaction conditions where applicable.',
          visual: _chemistryEvaluated,
        ),
      ],
      classwork: [
        ClassworkItem(
          subject: 'Science (Chemistry) • Period 4',
          subjectForeground: StitchColors.homeworkTeal700,
          subjectBackground: StitchColors.teal50,
          time: 'Wednesday, 12:45 PM',
          title: 'Types of Chemical Reactions Lab Demonstration',
          description: 'Observed displacement reaction between copper sulphate and iron nails.',
          attachment: 'Lab Demonstration Notes',
        ),
      ],
    ),
    19: HomeworkDay(
      day: 19,
      dateStr: 'Thursday, Nov 19, 2026',
      isToday: true,
      homework: [
        HomeworkTask(
          id: 'thu_math',
          subject: 'Mathematics',
          title: 'Heights & Distances (Exercise 8.2)',
          status: HomeworkTaskStatus.pending,
          statusText: 'Due Tomorrow',
          description: 'Complete problem set 1 through 14 from unit 8 textbook with clear step diagrams.',
          teacher: 'Mr. B. R. Sharma',
          metaRight: '2 Files attached',
          actionText: 'Submit',
          actionIcon: Icons.arrow_forward,
          instructions: 'Solve all questions from 1 to 14 of Exercise 8.2 in your clean Geometry notebook. Draw appropriate right-angled triangles using a ruler with angle of elevation and depression properly labeled.',
          attachmentName: 'Exercise_8.2_Reference_Figures.pdf',
          visual: _mathPending,
        ),
        HomeworkTask(
          id: 'thu_sci',
          subject: 'Science (Physics)',
          title: 'Refraction through Prisms Lab Sheet',
          status: HomeworkTaskStatus.pending,
          statusText: 'Draft Saved',
          description: 'Tabulate angle of incidence vs deviation values recorded in Thursday physics lab.',
          teacher: 'Dr. K. Acharya',
          metaRight: 'Due Nov 22',
          actionText: 'Continue',
          actionIcon: Icons.chevron_right,
          instructions: 'Tabulate angle of incidence vs deviation values recorded in physics lab. Calculate the refractive index of the glass prism using minimum deviation formula. Include neat graph.',
          attachmentName: 'Prism_Lab_Formula_Guide.pdf',
          visual: _physicsDraft,
        ),
        HomeworkTask(
          id: 'thu_soc',
          subject: 'Social Studies',
          title: 'Nepal Map Work: Mineral Resources',
          status: HomeworkTaskStatus.evaluated,
          statusText: 'A+ (95/100)',
          description: 'Locate and label Iron ore at Phulchoki, Limestone at Chobhar, and Copper mines.',
          teacher: 'Mr. D. Adhikari',
          metaRight: 'Evaluated',
          actionText: 'View Feedback',
          actionIcon: Icons.chevron_right,
          instructions: 'Locate and label Iron ore at Phulchoki, Limestone at Chobhar/Udayapur, and Copper mines at Bhutkhola. Use official cartography symbols according to SEE guidelines.',
          teacherRemark: 'Superb accuracy in boundary tracing and neat river legends. Well done Bivek!',
          visual: _socialEvaluated,
        ),
      ],
      classwork: [
        ClassworkItem(
          subject: 'Mathematics • Period 2',
          subjectForeground: StitchColors.indigo700,
          subjectBackground: StitchColors.indigo50,
          time: 'Today, 9:30 AM',
          title: 'Derivation of Trigonometric Ratios (30° & 60°)',
          description: 'Class board derivation copied into notebook. Complete formula summary chart.',
          attachment: '2 Board Photos',
        ),
        ClassworkItem(
          subject: 'Science (Chemistry) • Period 4',
          subjectForeground: StitchColors.homeworkAmber700,
          subjectBackground: StitchColors.amber50,
          time: 'Today, 11:15 AM',
          title: 'Periodic Table Trends & Ionization Energy',
          description: 'Group discussion on modern periodic law and s-block alkali metals reactivity.',
          attachment: 'Handout PDF (1.2 MB)',
        ),
      ],
    ),
    20: HomeworkDay(
      day: 20,
      dateStr: 'Friday, Nov 20, 2026',
      isToday: false,
      homework: [
        HomeworkTask(
          id: 'fri_eng',
          subject: 'English Literature',
          title: 'Essay on Sustainable Tourism in Pokhara (500 words)',
          status: HomeworkTaskStatus.pending,
          statusText: 'Due Nov 21',
          description: 'Write an analytical essay on balancing tourism income with environmental conservation.',
          teacher: 'Mrs. S. Koirala',
          metaRight: '1 Worksheet',
          actionText: 'Submit',
          actionIcon: Icons.arrow_forward,
          instructions: 'Structure: Introduction to Fewa lake ecosystem, economic impact, plastic waste challenges, eco-friendly policy solutions.',
          attachmentName: 'Pokhara_Eco_Tourism_Brief.pdf',
          visual: _englishPending,
        ),
        HomeworkTask(
          id: 'fri_comp',
          subject: 'Computer Science',
          title: 'C-Programming Loops & Arrays Assignment',
          status: HomeworkTaskStatus.pending,
          statusText: 'Due Nov 23',
          description: 'Write and test C programs for sorting 10 integer numbers and generating Fibonacci series.',
          teacher: 'Er. N. Shrestha',
          metaRight: 'Due Nov 23',
          actionText: 'Submit Code',
          actionIcon: Icons.arrow_forward,
          instructions: 'Submit either screenshots of running terminal outputs or attach .c source files.',
          attachmentName: 'Loop_Exercises_Sheet_3.pdf',
          visual: _computerPending,
        ),
        HomeworkTask(
          id: 'fri_nep',
          subject: 'Nepali Byakaran',
          title: 'व्याकरण: कारक र विभक्ति अभ्यास ४',
          status: HomeworkTaskStatus.pending,
          statusText: 'Due Nov 22',
          description: 'पाठ्यपुस्तकको अभ्यास ४ बाट सबै प्रश्नहरूको उत्तर सफा अक्षरमा लेख्नुहोस्।',
          teacher: 'श्री नारायण घिमिरे',
          metaRight: 'Due Nov 22',
          actionText: 'View Topic',
          actionIcon: Icons.arrow_forward,
          instructions: 'प्रथमा देखि सप्तमी सम्मका विभक्ति चिन्ह र उदाहरणसहित तालिका बनाउनुहोस्।',
          attachmentName: 'Karak_Bibhakti_Notes.pdf',
          visual: _nepaliPending,
        ),
      ],
      classwork: [
        ClassworkItem(
          subject: 'Computer Science • Period 1',
          subjectForeground: StitchColors.blue700,
          subjectBackground: StitchColors.blue50,
          time: 'Friday, 10:00 AM',
          title: 'Nested For Loops & Pattern Printing in C',
          description:
              'Coding session on printing pyramid and inverted star matrices.',
          attachment: 'Code Snips (GitHub Gist)',
        ),
        ClassworkItem(
          subject: 'Nepali • Period 5',
          subjectForeground: StitchColors.purple700,
          subjectBackground: StitchColors.homeworkPurple50,
          time: 'Friday, 1:45 PM',
          title: 'सन्तुष्टि कविताको भाव विस्तार',
          description: 'कवि शिरोमणि लेखनाथ पौड्यालको सन्तुष्टि कविताको मूल मर्म विश्लेषण।',
          attachment: 'Nepali Note Summary',
        ),
      ],
    ),
    21: HomeworkDay(
      day: 21,
      dateStr: 'Saturday, Nov 21, 2026',
      isToday: false,
      homework: [
        HomeworkTask(
          id: 'sat_rev',
          subject: 'Weekend Study Module',
          title: 'SEE Model Questions Mock Test 1',
          status: HomeworkTaskStatus.pending,
          statusText: 'Self-Paced Weekend',
          description: 'Solve Compulsory Science and Math 2082 SEE sample sets within 3-hour timer.',
          teacher: 'Guras Academic Council',
          metaRight: 'Practice Paper',
          actionText: 'Start Test',
          actionIcon: Icons.arrow_forward,
          instructions: 'Simulate exam environment. Time your paper strictly for 3 hours and self-check with marking scheme.',
          attachmentName: 'SEE_Model_Questions_Set_A.pdf',
          visual: _weekendPending,
        ),
      ],
      classwork: [
        ClassworkItem(
          subject: 'Weekend Self-Study',
          subjectForeground: StitchColors.homeworkStone600,
          subjectBackground: StitchColors.homeworkStone100,
          time: 'Saturday (Holiday)',
          title: 'SEE Model Question Set Revision',
          description: 'School closed for weekend. Revise weekly notes and complete pending homework.',
          attachment: 'Weekly Revision Guide',
        ),
      ],
    ),
  };
}

// Fixed badge/icon presets, one per subject + status combination.
const HomeworkVisual _mathEvaluated = HomeworkVisual(
  subjectForeground: StitchColors.indigo700,
  subjectBackground: StitchColors.indigo50,
  iconBackground: StitchColors.indigo50,
  iconBorder: StitchColors.homeworkIndigo100,
  iconForeground: StitchColors.homeworkIndigo600,
  statusForeground: StitchColors.emerald800,
  statusBackground: StitchColors.emerald50,
  statusBorder: StitchColors.homeworkEmerald100,
  accent: StitchColors.homeworkEmerald500,
  icon: Icons.calculate_outlined,
  statusIcon: Icons.workspace_premium_outlined,
);

const HomeworkVisual _mathPending = HomeworkVisual(
  subjectForeground: StitchColors.indigo700,
  subjectBackground: StitchColors.indigo50,
  iconBackground: StitchColors.indigo50,
  iconBorder: StitchColors.homeworkIndigo100,
  iconForeground: StitchColors.homeworkIndigo600,
  statusForeground: StitchColors.amber700,
  statusBackground: StitchColors.amber50,
  statusBorder: StitchColors.homeworkAmber200,
  accent: StitchColors.homeworkAmber500,
  icon: Icons.calculate_outlined,
  statusIcon: Icons.schedule,
);

const HomeworkVisual _biologySubmitted = HomeworkVisual(
  subjectForeground: StitchColors.emerald700,
  subjectBackground: StitchColors.emerald50,
  iconBackground: StitchColors.emerald50,
  iconBorder: StitchColors.homeworkEmerald100,
  iconForeground: StitchColors.emerald600,
  statusForeground: StitchColors.blue700,
  statusBackground: StitchColors.blue50,
  statusBorder: StitchColors.homeworkBlue200,
  accent: StitchColors.homeworkBlue500,
  icon: Icons.science_outlined,
  statusIcon: Icons.check_circle_outline,
);

const HomeworkVisual _englishEvaluated = HomeworkVisual(
  subjectForeground: StitchColors.homeworkRose700,
  subjectBackground: StitchColors.rose50,
  iconBackground: StitchColors.rose50,
  iconBorder: StitchColors.homeworkRose100,
  iconForeground: StitchColors.homeworkRose600,
  statusForeground: StitchColors.emerald800,
  statusBackground: StitchColors.emerald50,
  statusBorder: StitchColors.homeworkEmerald100,
  accent: StitchColors.homeworkEmerald500,
  icon: Icons.menu_book_outlined,
  statusIcon: Icons.workspace_premium_outlined,
);

const HomeworkVisual _englishPending = HomeworkVisual(
  subjectForeground: StitchColors.homeworkRose700,
  subjectBackground: StitchColors.rose50,
  iconBackground: StitchColors.rose50,
  iconBorder: StitchColors.homeworkRose100,
  iconForeground: StitchColors.homeworkRose600,
  statusForeground: StitchColors.amber700,
  statusBackground: StitchColors.amber50,
  statusBorder: StitchColors.homeworkAmber200,
  accent: StitchColors.homeworkAmber500,
  icon: Icons.menu_book_outlined,
  statusIcon: Icons.schedule,
);

const HomeworkVisual _accountancyEvaluated = HomeworkVisual(
  subjectForeground: StitchColors.homeworkCyan700,
  subjectBackground: StitchColors.homeworkCyan50,
  iconBackground: StitchColors.homeworkCyan50,
  iconBorder: StitchColors.homeworkCyan100,
  iconForeground: StitchColors.homeworkCyan600,
  statusForeground: StitchColors.emerald800,
  statusBackground: StitchColors.emerald50,
  statusBorder: StitchColors.homeworkEmerald100,
  accent: StitchColors.homeworkEmerald500,
  icon: Icons.receipt_long_outlined,
  statusIcon: Icons.workspace_premium_outlined,
);

const HomeworkVisual _healthSubmitted = HomeworkVisual(
  subjectForeground: StitchColors.homeworkAmber700,
  subjectBackground: StitchColors.amber50,
  iconBackground: StitchColors.amber50,
  iconBorder: StitchColors.homeworkAmber100,
  iconForeground: StitchColors.homeworkAmber600,
  statusForeground: StitchColors.blue700,
  statusBackground: StitchColors.blue50,
  statusBorder: StitchColors.homeworkBlue200,
  accent: StitchColors.homeworkBlue500,
  icon: Icons.monitor_heart_outlined,
  statusIcon: Icons.check_circle_outline,
);

const HomeworkVisual _chemistryEvaluated = HomeworkVisual(
  subjectForeground: StitchColors.homeworkTeal700,
  subjectBackground: StitchColors.teal50,
  iconBackground: StitchColors.teal50,
  iconBorder: StitchColors.homeworkTeal100,
  iconForeground: StitchColors.homeworkTeal600,
  statusForeground: StitchColors.emerald800,
  statusBackground: StitchColors.emerald50,
  statusBorder: StitchColors.homeworkEmerald100,
  accent: StitchColors.homeworkEmerald500,
  icon: Icons.science_outlined,
  statusIcon: Icons.workspace_premium_outlined,
);

const HomeworkVisual _physicsDraft = HomeworkVisual(
  subjectForeground: StitchColors.homeworkAmber700,
  subjectBackground: StitchColors.amber50,
  iconBackground: StitchColors.amber50,
  iconBorder: StitchColors.homeworkAmber100,
  iconForeground: StitchColors.homeworkAmber600,
  statusForeground: StitchColors.homeworkCyan800,
  statusBackground: StitchColors.homeworkCyan50,
  statusBorder: StitchColors.homeworkCyan200,
  accent: StitchColors.homeworkCyan600,
  icon: Icons.science_outlined,
  statusIcon: Icons.edit_outlined,
);

const HomeworkVisual _socialEvaluated = HomeworkVisual(
  subjectForeground: StitchColors.emerald700,
  subjectBackground: StitchColors.emerald50,
  iconBackground: StitchColors.emerald50,
  iconBorder: StitchColors.homeworkEmerald100,
  iconForeground: StitchColors.emerald600,
  statusForeground: StitchColors.emerald800,
  statusBackground: StitchColors.emerald50,
  statusBorder: StitchColors.homeworkEmerald100,
  accent: StitchColors.homeworkEmerald500,
  icon: Icons.public_outlined,
  statusIcon: Icons.workspace_premium_outlined,
);

const HomeworkVisual _computerPending = HomeworkVisual(
  subjectForeground: StitchColors.blue700,
  subjectBackground: StitchColors.blue50,
  iconBackground: StitchColors.blue50,
  iconBorder: StitchColors.homeworkBlue100,
  iconForeground: StitchColors.homeworkBlue600,
  statusForeground: StitchColors.amber700,
  statusBackground: StitchColors.amber50,
  statusBorder: StitchColors.homeworkAmber200,
  accent: StitchColors.homeworkAmber500,
  icon: Icons.code,
  statusIcon: Icons.schedule,
);

const HomeworkVisual _nepaliPending = HomeworkVisual(
  subjectForeground: StitchColors.purple700,
  subjectBackground: StitchColors.homeworkPurple50,
  iconBackground: StitchColors.homeworkPurple50,
  iconBorder: StitchColors.homeworkPurple100,
  iconForeground: StitchColors.purple700,
  statusForeground: StitchColors.homeworkStone600,
  statusBackground: StitchColors.homeworkStone100,
  statusBorder: StitchColors.homeworkStone200,
  accent: StitchColors.homeworkPurple600,
  icon: Icons.edit_outlined,
  statusIcon: Icons.schedule,
);

const HomeworkVisual _weekendPending = HomeworkVisual(
  subjectForeground: StitchColors.primary,
  subjectBackground: StitchColors.homeworkCrimson50,
  iconBackground: StitchColors.homeworkCrimson50,
  iconBorder: StitchColors.homeworkCrimson100,
  iconForeground: StitchColors.primary,
  statusForeground: StitchColors.primary,
  statusBackground: StitchColors.homeworkCrimson100,
  statusBorder: StitchColors.homeworkCrimson200,
  accent: StitchColors.primary,
  icon: Icons.auto_awesome,
  statusIcon: Icons.calendar_today_outlined,
);
