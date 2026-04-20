import 'package:flutter/material.dart';
import 'test_screen.dart';

class FeedScreen extends StatelessWidget {
  const FeedScreen({super.key});

  static const List<Map<String, dynamic>> _tips = [
    {
      'icon': Icons.air,
      'color': Color(0xFF42A5F5),
      'tip': '5 daqiqa chuqur nafas oling',
      'desc': 'Sekin nafas olib, asta chiqaring. Bu stress va tashvishni kamaytiradi.',
    },
    {
      'icon': Icons.park,
      'color': Color(0xFF66BB6A),
      'tip': 'Tabiatda 10 daqiqa sayr qiling',
      'desc': 'Ko\'k osmon va yashil o\'t ko\'nglingizni yengillashtiradi.',
    },
    {
      'icon': Icons.music_note,
      'color': Color(0xFFAB47BC),
      'tip': 'Yoqtirgan musiqangizni tinglang',
      'desc': 'Sevimli qo\'shiq kayfiyatingizni ko\'taradi va energiya beradi.',
    },
    {
      'icon': Icons.book,
      'color': Color(0xFFFF7043),
      'tip': 'Minnatdorchilik daftarini yuring',
      'desc': 'Har kuni 3 ta yaxshi narsani yozing. Ijobiy fikrlash odatini shakllantiradi.',
    },
    {
      'icon': Icons.people,
      'color': Color(0xFF26C6DA),
      'tip': 'Yaqinlaringiz bilan suhbatlashing',
      'desc': 'Ichingizni to\'kib soling — bu yukni yengillashtiradi.',
    },
    {
      'icon': Icons.water_drop,
      'color': Color(0xFF29B6F6),
      'tip': 'Kuniga 8 stakan suv iching',
      'desc': 'Organizmni suv bilan ta\'minlash miyaning ishlashini yaxshilaydi.',
    },
    {
      'icon': Icons.bedtime,
      'color': Color(0xFF5C6BC0),
      'tip': 'Sifatli uxlang (7–9 soat)',
      'desc': 'To\'liq uyqu emotsional muvozanatni saqlashga yordam beradi.',
    },
    {
      'icon': Icons.self_improvement,
      'color': Color(0xFFEC407A),
      'tip': 'Meditatsiya yoki yoga qiling',
      'desc': '10 daqiqalik tinch o\'tirish ham aqliy holatni sezilarli yaxshilaydi.',
    },
    {
      'icon': Icons.sports_basketball,
      'color': Color(0xFFFFA726),
      'tip': 'Jismoniy mashq qiling',
      'desc': 'Harakat endorfin ishlab chiqaradi — tabiiy kayfiyat ko\'taruvchi.',
    },
    {
      'icon': Icons.favorite,
      'color': Color(0xFFEF5350),
      'tip': 'O\'zingizni sevishni o\'rganing',
      'desc': 'Har kuni oynaga qarab: "Men bunga loyiqman" — deng.',
    },
    {
      'icon': Icons.phone_disabled,
      'color': Color(0xFF78909C),
      'tip': 'Telefonni vaqti-vaqti bilan qo\'ying',
      'desc': 'Raqamli detoks asab tizimini tiklashga yordam beradi.',
    },
    {
      'icon': Icons.draw,
      'color': Color(0xFF26A69A),
      'tip': 'Ijodiy mashg\'ulot bilan shug\'ullaning',
      'desc': 'Rasm chizish, yozish yoki hunarmandchilik — stress terapiyasidir.',
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F6FA),
      appBar: AppBar(
        title: const Text('Bugungi Kun Uchun Maslahatlar'),
        flexibleSpace: Container(
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              colors: [Color(0xFF5C6BC0), Color(0xFF7E57C2)],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
          ),
        ),
      ),
      body: ListView(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        children: [
          // Test boshlash bloki
          _buildTestCard(context),
          const SizedBox(height: 20),

          // Maslahatlar sarlavhasi
          const Padding(
            padding: EdgeInsets.only(left: 4, bottom: 10),
            child: Text(
              '💡 Kunlik Maslahatlar',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.w700,
                color: Color(0xFF3D3D3D),
              ),
            ),
          ),

          // Maslahatlar ro'yxati
          ..._tips.map((tip) => _buildTipCard(tip)),
          const SizedBox(height: 12),
        ],
      ),
    );
  }

  Widget _buildTestCard(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [Color(0xFF5C6BC0), Color(0xFF9575CD)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: const Color(0xFF5C6BC0).withOpacity(0.4),
            blurRadius: 16,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(10),
                  decoration: BoxDecoration(
                    color: Colors.white.withOpacity(0.2),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: const Icon(
                    Icons.psychology,
                    color: Colors.white,
                    size: 28,
                  ),
                ),
                const SizedBox(width: 14),
                const Expanded(
                  child: Text(
                    'Bugungi ruhiy holatingizni tekshiring',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 17,
                      fontWeight: FontWeight.w700,
                      height: 1.3,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            const Text(
              'PHQ-9 testi orqali ruhiy holatinizni aniqlab oling. Atigi 5 daqiqa vaqt oladi.',
              style: TextStyle(
                color: Colors.white70,
                fontSize: 13,
                height: 1.5,
              ),
            ),
            const SizedBox(height: 18),
            ElevatedButton.icon(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => const TestScreen()),
                );
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.white,
                foregroundColor: const Color(0xFF5C6BC0),
                padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
                elevation: 0,
              ),
              icon: const Icon(Icons.play_arrow_rounded, size: 20),
              label: const Text(
                'Testni Boshlash',
                style: TextStyle(fontWeight: FontWeight.w700, fontSize: 15),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildTipCard(Map<String, dynamic> tip) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Card(
        elevation: 2,
        shadowColor: Colors.black12,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  color: (tip['color'] as Color).withOpacity(0.12),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Icon(
                  tip['icon'] as IconData,
                  color: tip['color'] as Color,
                  size: 24,
                ),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      tip['tip'] as String,
                      style: const TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.w700,
                        color: Color(0xFF2D2D2D),
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      tip['desc'] as String,
                      style: const TextStyle(
                        fontSize: 13,
                        color: Color(0xFF757575),
                        height: 1.4,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}