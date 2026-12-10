import 'package:flutter/material.dart';
import '../theme/app_theme.dart';
import '../widgets/section_title.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});
  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _tab = 0;
  String _operator = 'সব অপারেটর';
  final List<String> _operators = ['সব অপারেটর', 'গ্রামীণফোন', 'স্কিটো', 'বাংলালিংক', 'রবি', 'এয়ারটেল', 'টেলিটক', 'রাইজ'];
  final List<_Category> _categories = const [
    _Category('এমবি', Icons.wifi_rounded),
    _Category('মিনিট', Icons.call_rounded),
    _Category('এমবি + মিনিট', Icons.all_inclusive_rounded),
    _Category('সুপার অফার', Icons.local_offer_rounded),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text('Smart Data Point', style: TextStyle(fontSize: 19, fontWeight: FontWeight.w800)),
          Text('সহজে রিচার্জ, পছন্দের অফার', style: TextStyle(fontSize: 11, color: Colors.white70)),
        ]),
        actions: [IconButton(onPressed: () => _message('নোটিশ বোর্ড শিগগিরই যুক্ত হবে।'), icon: const Icon(Icons.notifications_none_rounded)), const SizedBox(width: 4)],
      ),
      body: IndexedStack(index: _tab, children: [
        _homeBody(),
        _simplePage('অফারসমূহ', 'এখানে সব অপারেটরের অফার দেখা যাবে।'),
        _simplePage('অর্ডার ইতিহাস', 'আপনার রিচার্জ ও অফারের অর্ডার এখানে থাকবে।'),
        _simplePage('প্রোফাইল', 'আপনার অ্যাকাউন্টের তথ্য ও সেটিংস।'),
      ]),
      bottomNavigationBar: NavigationBar(
        selectedIndex: _tab,
        onDestinationSelected: (value) => setState(() => _tab = value),
        destinations: const [
          NavigationDestination(icon: Icon(Icons.home_outlined), selectedIcon: Icon(Icons.home), label: 'হোম'),
          NavigationDestination(icon: Icon(Icons.local_offer_outlined), selectedIcon: Icon(Icons.local_offer), label: 'অফার'),
          NavigationDestination(icon: Icon(Icons.receipt_long_outlined), selectedIcon: Icon(Icons.receipt_long), label: 'অর্ডার'),
          NavigationDestination(icon: Icon(Icons.person_outline), selectedIcon: Icon(Icons.person), label: 'প্রোফাইল'),
        ],
      ),
    );
  }

  Widget _homeBody() => SafeArea(
        child: ListView(
          padding: const EdgeInsets.only(bottom: 24),
          children: [
            _welcomeCard(),
            const SectionTitle('সেবা বেছে নিন'),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: GridView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                itemCount: _categories.length,
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(crossAxisCount: 2, mainAxisSpacing: 12, crossAxisSpacing: 12, childAspectRatio: 1.65),
                itemBuilder: (context, index) {
                  final item = _categories[index];
                  return InkWell(
                    borderRadius: BorderRadius.circular(18),
                    onTap: () => _message('${item.name} অফার শিগগিরই যুক্ত হবে।'),
                    child: Card(child: Padding(padding: const EdgeInsets.all(14), child: Column(crossAxisAlignment: CrossAxisAlignment.start, mainAxisAlignment: MainAxisAlignment.center, children: [
                      CircleAvatar(backgroundColor: AppTheme.paleBlue, foregroundColor: AppTheme.blue, child: Icon(item.icon)),
                      const SizedBox(height: 9), Text(item.name, style: const TextStyle(fontWeight: FontWeight.w800, fontSize: 14)),
                    ]))),
                  );
                },
              ),
            ),
            const SectionTitle('অপারেটর নির্বাচন করুন'),
            SizedBox(height: 42, child: ListView.separated(
              padding: const EdgeInsets.symmetric(horizontal: 16), scrollDirection: Axis.horizontal,
              itemCount: _operators.length, separatorBuilder: (_, __) => const SizedBox(width: 8),
              itemBuilder: (context, index) {
                final name = _operators[index];
                final selected = _operator == name;
                return ChoiceChip(label: Text(name), selected: selected, onSelected: (_) => setState(() => _operator = name), selectedColor: AppTheme.paleBlue, labelStyle: TextStyle(color: selected ? AppTheme.blue : const Color(0xFF43536B), fontWeight: FontWeight.w600));
              },
            )),
            const SectionTitle('দ্রুত রিচার্জ'),
            Card(margin: const EdgeInsets.symmetric(horizontal: 16), child: Padding(padding: const EdgeInsets.all(16), child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Text('নির্বাচিত অপারেটর: $_operator', style: const TextStyle(fontWeight: FontWeight.w700)),
              const SizedBox(height: 12),
              const Text('রিচার্জ ও পেমেন্ট সুবিধা চালু হলে এখান থেকে ব্যবহার করতে পারবেন।', style: TextStyle(color: Color(0xFF68778D), height: 1.5)),
              const SizedBox(height: 12),
              SizedBox(width: double.infinity, child: FilledButton.icon(onPressed: () => _message('রিচার্জ ফিচারটি এখনো প্রস্তুত হচ্ছে।'), icon: const Icon(Icons.flash_on_rounded), label: const Text('রিচার্জ করুন'))),
            ]))),
            const SectionTitle('সহায়তা'),
            Card(margin: const EdgeInsets.symmetric(horizontal: 16), child: ListTile(leading: const CircleAvatar(backgroundColor: AppTheme.paleBlue, child: Icon(Icons.support_agent, color: AppTheme.blue)), title: const Text('কোনো সাহায্য প্রয়োজন?', style: TextStyle(fontWeight: FontWeight.w700)), subtitle: const Text('সাপোর্ট সেন্টার শিগগিরই চালু হবে'), trailing: const Icon(Icons.chevron_right), onTap: () => _message('সাপোর্ট সেন্টার শিগগিরই যুক্ত হবে।'))),
          ],
        ),
      );

  Widget _welcomeCard() => Container(
        margin: const EdgeInsets.fromLTRB(16, 16, 16, 0), padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(gradient: const LinearGradient(colors: [AppTheme.navy, AppTheme.blue]), borderRadius: BorderRadius.circular(22)),
        child: const Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text('স্বাগতম!', style: TextStyle(color: Colors.white70, fontSize: 13)),
          SizedBox(height: 5), Text('আপনার প্রয়োজনীয়\nরিচার্জ ও ডাটা অফার', style: TextStyle(color: Colors.white, fontSize: 22, height: 1.3, fontWeight: FontWeight.w800)),
          SizedBox(height: 10), Text('Smart Data Point-এর সঙ্গে থাকুন', style: TextStyle(color: Colors.white70, fontSize: 12)),
        ]),
      );

  Widget _simplePage(String title, String description) => Center(child: Padding(padding: const EdgeInsets.all(28), child: Column(mainAxisSize: MainAxisSize.min, children: [const Icon(Icons.construction_rounded, size: 48, color: AppTheme.blue), const SizedBox(height: 14), Text(title, style: const TextStyle(fontSize: 20, fontWeight: FontWeight.w800)), const SizedBox(height: 8), Text(description, textAlign: TextAlign.center, style: const TextStyle(color: Colors.black54))])));

  void _message(String text) => ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(text)));
}

class _Category {
  const _Category(this.name, this.icon);
  final String name;
  final IconData icon;
}
