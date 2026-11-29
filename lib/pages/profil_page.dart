import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../models/profile.dart';
import '../widgets/hobby_item.dart';
import '../widgets/info_card.dart';
import '../widgets/skill_item.dart';
import '../widgets/edit_profil_sheet.dart';

class ProfilPage extends StatefulWidget {
  final bool isDark;
  final VoidCallback onToggleTheme;
  const ProfilPage({super.key, required this.isDark, required this.onToggleTheme});

  @override
  State<ProfilPage> createState() => _ProfilPageState();
}

class _ProfilPageState extends State<ProfilPage> {
  final Profile profil = dataProfil;

  void _salin(String teks) {
    Clipboard.setData(ClipboardData(text: teks));
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(SnackBar(content: Text('Disalin: $teks')));
  }
  void _editProfil() {
    showModalBottomSheet(
    context: context,
    isScrollControlled: true,
    builder: (_) => EditProfilSheet(profil: profil, onSimpan: () => setState(() {})),
  );
}
  Widget _header(ColorScheme cs) {
    return SizedBox(
      height: 250,
      child: Stack(
        children: [
          Container(
            height: 190,
            decoration: BoxDecoration(
              gradient: LinearGradient(colors: [cs.primary, cs.secondary], begin: Alignment.topLeft, end: Alignment.bottomRight),
              borderRadius: const BorderRadius.vertical(bottom: Radius.circular(32)),
            ),
          ),
          Positioned(
            top: 40,
            right: 12,
            child: IconButton(
              tooltip: 'Ganti tema',
              onPressed: widget.onToggleTheme,
              icon: Icon(widget.isDark ? Icons.light_mode : Icons.dark_mode, color: Colors.white),
            ),
          ),
          Positioned(
            top: 50,
            left: 20,
            child: Text('Profil Mahasiswa', style: Theme.of(context).textTheme.titleLarge?.copyWith(color: Colors.white, fontWeight: FontWeight.bold)),
          ),
          Align(
            alignment: Alignment.bottomCenter,
            child: Container(
              padding: const EdgeInsets.all(4),
              decoration: BoxDecoration(shape: BoxShape.circle, color: Theme.of(context).scaffoldBackgroundColor),
              child: ClipOval(
                child: profil.fotoBytes != null
                ? Image.memory(profil.fotoBytes!, width: 120, height: 120, fit: BoxFit.cover)
                : Image.asset(
                  'assets/foto.png',
                    width: 120,
                     height: 120,
                    fit: BoxFit.cover,
                    errorBuilder: (_, __, ___) => const Icon(Icons.account_circle, size: 120),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _judul(String teks) => Padding(
        padding: const EdgeInsets.only(top: 24, bottom: 8),
        child: Text(teks, style: Theme.of(context).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold)),
      );

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final info = <(IconData, String, String, bool)>[
      (Icons.badge, 'NIM', profil.nim, false),
      (Icons.school, 'Jurusan', profil.jurusan, false),
      (Icons.email, 'Email', profil.email, true),
      (Icons.phone, 'Telepon', profil.telepon, true),
    ];

    return Scaffold(
      floatingActionButton: FloatingActionButton.extended(
        onPressed: _editProfil,
        icon: const Icon(Icons.edit),
        label: const Text('Edit'),
      ),
      body: SingleChildScrollView(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 700),
            child: Column(
              children: [
                _header(cs),
                const SizedBox(height: 8),
                Text(profil.nama, style: Theme.of(context).textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.bold)),
                Text(profil.ringkasan(), style: Theme.of(context).textTheme.bodySmall),
                const SizedBox(height: 8),
                // Tap chip untuk mengganti status (setState)
                ActionChip(
                  avatar: Icon(Icons.circle, size: 12, color: profil.status.warna),
                  label: Text('Status: ${profil.status.label}'),
                  onPressed: () => setState(profil.gantiStatus),
                ),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      _judul('Informasi'),
                      ListView.builder(
                        shrinkWrap: true,
                        physics: const NeverScrollableScrollPhysics(),
                        itemCount: info.length,
                        itemBuilder: (_, i) {
                          final d = info[i];
                          return InfoCard(icon: d.$1, label: d.$2, value: d.$3, onTap: d.$4 ? () => _salin(d.$3) : null);
                        },
                      ),
                      _judul('Skill (rata-rata ${(profil.rataRataSkill * 100).round()}%)'),
                      ListView.builder(
                        shrinkWrap: true,
                        physics: const NeverScrollableScrollPhysics(),
                        itemCount: profil.skill.length,
                        itemBuilder: (_, i) => SkillItem(skill: profil.skill[i]),
                      ),
                      _judul('Hobi'),
                      LayoutBuilder(builder: (context, c) {
                        final kolom = c.maxWidth > 500 ? 4 : 2; // responsif
                        return GridView.builder(
                          shrinkWrap: true,
                          physics: const NeverScrollableScrollPhysics(),
                          itemCount: profil.hobi.length,
                          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(crossAxisCount: kolom, crossAxisSpacing: 12, mainAxisSpacing: 12, childAspectRatio: 1.3),
                          itemBuilder: (_, i) => HobbyItem(hobi: profil.hobi[i]),
                        );
                      }),
                      const SizedBox(height: 32),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
