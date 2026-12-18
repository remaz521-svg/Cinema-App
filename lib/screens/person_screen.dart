import 'package:flutter/material.dart';

class PersonScreen extends StatelessWidget {
  const PersonScreen({super.key});

  // ألوان تطبيق سينما.
  static const Color purple = Color(0xFF8B5CF6);
  static const Color background = Color(0xFF0D0B14);
  static const Color cardColor = Color(0xFF211B32);
  static const Color secondaryText = Color(0xFFA8A2B3);

  // إظهار رسالة للمستخدم.
  void showMessage(BuildContext context, String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        backgroundColor: purple,
        behavior: SnackBarBehavior.floating,
      ),
    );
  }

  // الانتقال إلى صفحة تسجيل الدخول.
  void openLogin(BuildContext context) {
    Navigator.pushNamed(context, 'LoginScreen');
  }

  // الانتقال إلى صفحة إنشاء حساب.
  void openSignup(BuildContext context) {
    Navigator.pushNamed(context, 'SignupScreen');
  }

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        backgroundColor: background,
        body: SafeArea(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // عنوان الصفحة.
                const Text(
                  'حسابي',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 28,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                const SizedBox(height: 25),

                // صورة وبيانات المستخدم.
                Center(
                  child: Column(
                    children: [
                      Container(
                        padding: const EdgeInsets.all(4),
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          border: Border.all(color: purple, width: 3),
                        ),
                        child: const CircleAvatar(
                          radius: 48,
                          backgroundColor: cardColor,
                          child: Icon(Icons.person, size: 55, color: purple),
                        ),
                      ),

                      const SizedBox(height: 14),

                      const Text(
                        'مرحباً بك في سينما',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 22,
                          fontWeight: FontWeight.bold,
                        ),
                      ),

                      const SizedBox(height: 5),

                      const Text(
                        'عالمك الخاص للأفلام',
                        style: TextStyle(color: Colors.white54, fontSize: 14),
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 30),

                // إحصائيات المستخدم.
                Row(
                  children: [
                    Expanded(child: statCard(Icons.favorite, '0', 'المفضلة')),
                    const SizedBox(width: 12),
                    Expanded(child: statCard(Icons.movie, '0', 'تمت مشاهدتها')),
                  ],
                ),

                const SizedBox(height: 30),

                // قسم الحساب.
                const Text(
                  'حساب المستخدم',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 19,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                const SizedBox(height: 12),

                // تسجيل الدخول.
                profileItem(
                  context,
                  Icons.login,
                  'تسجيل الدخول',
                  'لديك حساب؟ سجل دخولك الآن',
                ),

                // إنشاء حساب جديد.
                profileItem(
                  context,
                  Icons.person_add_alt_1,
                  'إنشاء حساب جديد',
                  'انضم إلى عالم سينما',
                ),

                const SizedBox(height: 25),

                // قسم مكتبتي.
                const Text(
                  'مكتبتي',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 19,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                const SizedBox(height: 12),

                profileItem(
                  context,
                  Icons.favorite_outline,
                  'أفلامي المفضلة',
                  'الأفلام التي قمت بحفظها',
                ),

                profileItem(
                  context,
                  Icons.history,
                  'سجل المشاهدة',
                  'الأفلام التي شاهدتها',
                ),

                const SizedBox(height: 25),

                // قسم الإعدادات.
                const Text(
                  'الإعدادات',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 19,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                const SizedBox(height: 12),

                profileItem(
                  context,
                  Icons.person_outline,
                  'معلومات الحساب',
                  'إدارة معلوماتك الشخصية',
                ),

                profileItem(
                  context,
                  Icons.notifications_none,
                  'الإشعارات',
                  'إعدادات التنبيهات',
                ),

                // المظهر.
                Container(
                  margin: const EdgeInsets.only(bottom: 10),
                  decoration: BoxDecoration(
                    color: cardColor,
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: const ListTile(
                    leading: Icon(Icons.dark_mode_outlined, color: purple),
                    title: Text(
                      'المظهر',
                      style: TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    subtitle: Text(
                      'الوضع الداكن',
                      style: TextStyle(color: Colors.white54, fontSize: 12),
                    ),
                    trailing: Text(
                      'مفعّل',
                      style: TextStyle(color: purple, fontSize: 12),
                    ),
                  ),
                ),

                profileItem(
                  context,
                  Icons.info_outline,
                  'حول التطبيق',
                  'تعرف على تطبيق سينما',
                ),

                const SizedBox(height: 20),

                // تسجيل الخروج.
                InkWell(
                  borderRadius: BorderRadius.circular(16),
                  onTap: () {
                    showMessage(
                      context,
                      'ميزة تسجيل الخروج ستتوفر عند إضافة نظام الحسابات',
                    );
                  },
                  child: Container(
                    padding: const EdgeInsets.all(17),
                    decoration: BoxDecoration(
                      color: Colors.red.withOpacity(0.08),
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: const Row(
                      children: [
                        Icon(Icons.logout, color: Colors.redAccent),
                        SizedBox(width: 12),
                        Text(
                          'تسجيل الخروج',
                          style: TextStyle(
                            color: Colors.redAccent,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),

                const SizedBox(height: 25),

                // حقوق التطبيق.
                const Center(
                  child: Text(
                    'CINEMA APP • 2026',
                    style: TextStyle(
                      color: Colors.white30,
                      fontSize: 12,
                      letterSpacing: 2,
                    ),
                  ),
                ),

                const SizedBox(height: 15),
              ],
            ),
          ),
        ),
      ),
    );
  }

  // تصميم بطاقات الإحصائيات.
  Widget statCard(IconData icon, String number, String label) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 20),
      decoration: BoxDecoration(
        color: cardColor,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: purple.withOpacity(0.2)),
      ),
      child: Column(
        children: [
          Icon(icon, color: purple, size: 27),

          const SizedBox(height: 10),

          Text(
            number,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 23,
              fontWeight: FontWeight.bold,
            ),
          ),

          const SizedBox(height: 5),

          Text(
            label,
            style: const TextStyle(color: Colors.white60, fontSize: 13),
          ),
        ],
      ),
    );
  }

  // تصميم عناصر القائمة مع تحديد وظيفة كل زر.
  Widget profileItem(
    BuildContext context,
    IconData icon,
    String title,
    String subtitle,
  ) {
    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      decoration: BoxDecoration(
        color: cardColor,
        borderRadius: BorderRadius.circular(16),
      ),
      child: ListTile(
        onTap: () {
          // فتح صفحة تسجيل الدخول.
          if (title == 'تسجيل الدخول') {
            openLogin(context);
          }
          // فتح صفحة إنشاء الحساب.
          else if (title == 'إنشاء حساب جديد') {
            openSignup(context);
          }
          // بقية الخيارات.
          else {
            showMessage(context, 'سيتم تفعيل $title قريباً');
          }
        },

        leading: Icon(icon, color: purple, size: 25),

        title: Text(
          title,
          style: const TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
          ),
        ),

        subtitle: Text(
          subtitle,
          style: const TextStyle(color: Colors.white54, fontSize: 12),
        ),

        trailing: const Icon(
          Icons.arrow_forward_ios,
          color: Colors.white38,
          size: 15,
        ),
      ),
    );
  }
}
