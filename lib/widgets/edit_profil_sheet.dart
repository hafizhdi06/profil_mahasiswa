import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import '../models/profile.dart';

class EditProfilSheet extends StatefulWidget {
  final Profile profil;
  final VoidCallback onSimpan;
  const EditProfilSheet({super.key, required this.profil, required this.onSimpan});

  @override
  State<EditProfilSheet> createState() => _EditProfilSheetState();
}

class _EditProfilSheetState extends State<EditProfilSheet> {
  final _formKey = GlobalKey<FormState>();
  late final _nama = TextEditingController(text: widget.profil.nama);
  late final _nim = TextEditingController(text: widget.profil.nim);
  late final _jurusan = TextEditingController(text: widget.profil.jurusan);
  late final _email = TextEditingController(text: widget.profil.email);
  late final _telepon = TextEditingController(text: widget.profil.telepon);
  late var _foto = widget.profil.fotoBytes;

  Future<void> _pilihFoto() async {
    final x = await ImagePicker().pickImage(source: ImageSource.gallery, maxWidth: 800);
    if (x == null) return;
    final bytes = await x.readAsBytes();
    setState(() => _foto = bytes);
  }

  void _simpan() {
    if (!_formKey.currentState!.validate()) return;
    final p = widget.profil;
    p.nama = _nama.text.trim();
    p.nim = _nim.text.trim();
    p.jurusan = _jurusan.text.trim();
    p.email = _email.text.trim();
    p.telepon = _telepon.text.trim();
    p.fotoBytes = _foto;
    widget.onSimpan();
    Navigator.pop(context);
  }

  Widget _field(TextEditingController c, String label, IconData icon, {TextInputType? type}) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: TextFormField(
        controller: c,
        keyboardType: type,
        decoration: InputDecoration(labelText: label, prefixIcon: Icon(icon), border: OutlineInputBorder(borderRadius: BorderRadius.circular(12))),
        validator: (v) => (v == null || v.trim().isEmpty) ? '$label wajib diisi' : null,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.fromLTRB(16, 16, 16, MediaQuery.of(context).viewInsets.bottom + 16),
      child: SingleChildScrollView(
        child: Form(
          key: _formKey,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text('Edit Profil', style: Theme.of(context).textTheme.titleLarge),
              const SizedBox(height: 16),
              GestureDetector(
                onTap: _pilihFoto,
                child: Stack(
                  alignment: Alignment.bottomRight,
                  children: [
                    ClipOval(
                      child: _foto != null
                          ? Image.memory(_foto!, width: 100, height: 100, fit: BoxFit.cover)
                          : Image.asset('assets/foto.png', width: 100, height: 100, fit: BoxFit.cover),
                    ),
                    const CircleAvatar(radius: 16, child: Icon(Icons.camera_alt, size: 16)),
                  ],
                ),
              ),
              const SizedBox(height: 16),
              _field(_nama, 'Nama', Icons.person),
              _field(_nim, 'NIM', Icons.badge, type: TextInputType.number),
              _field(_jurusan, 'Jurusan', Icons.school),
              _field(_email, 'Email', Icons.email, type: TextInputType.emailAddress),
              _field(_telepon, 'Telepon', Icons.phone, type: TextInputType.phone),
              SizedBox(
                width: double.infinity,
                child: FilledButton.icon(onPressed: _simpan, icon: const Icon(Icons.save), label: const Text('Simpan')),
              ),
            ],
          ),
        ),
      ),
    );
  }
}