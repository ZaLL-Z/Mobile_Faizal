import 'package:flutter/material.dart';

class LayarBMI extends StatefulWidget {
  const LayarBMI({super.key});

  @override
  State<LayarBMI> createState() => _BMIScreenState();
}

class _BMIScreenState extends State<LayarBMI> {
  static const Color _primary = Color(0xFF6C63FF);
  static const Color _primaryDark = Color(0xFF4A43D8);
  static const Color _background = Color(0xFFF6F7FC);
  static const Color _card = Color(0xFFFFFFFF);

  final _bbController = TextEditingController();
  final _tbController = TextEditingController();

  String _gender = 'Laki-laki';
  String _genderHasil = '';
  double? _hasilBMI;
  String _keterangan = "Masukkan Data Anda!!!";
  Color _warnaHasil = _primary;

  void _hitungBMI() {
    final double bb = double.tryParse(_bbController.text) ?? 0;
    final double tb = double.tryParse(_tbController.text) ?? 0;

    setState(() {
      if (bb > 0 && tb > 0) {
        final double tbM = tb / 100;
        final double hasil = bb / (tbM * tbM);

        _hasilBMI = hasil;
        _genderHasil = _gender;

        if (_gender == 'Laki-laki') {
          if (hasil < 18.5) {
            _keterangan = "Kekurangan Berat Badan";
            _warnaHasil = const Color(0xFFF59E0B);
          } else if (hasil <= 25) {
            _keterangan = "Berat Badan Ideal";
            _warnaHasil = const Color(0xFF10B981);
          } else if (hasil <= 27) {
            _keterangan = "Kelebihan Berat Badan";
            _warnaHasil = const Color(0xFFF97316);
          } else {
            _keterangan = "Obesitas";
            _warnaHasil = const Color(0xFFEF4444);
          }
        } else {
          if (hasil < 17) {
            _keterangan = "Kekurangan Berat Badan";
            _warnaHasil = const Color(0xFFF59E0B);
          } else if (hasil <= 23) {
            _keterangan = "Berat Badan Ideal";
            _warnaHasil = const Color(0xFF10B981);
          } else if (hasil <= 27) {
            _keterangan = "Kelebihan Berat Badan";
            _warnaHasil = const Color(0xFFF97316);
          } else {
            _keterangan = "Obesitas";
            _warnaHasil = const Color(0xFFEF4444);
          }
        }
      } else {
        _hasilBMI = null;
        _genderHasil = '';
        _keterangan = 'Data Tidak Valid';
        _warnaHasil = const Color(0xFFEF4444);
      }
    });
  }

  void _resetBMI() {
    _bbController.clear();
    _tbController.clear();
    setState(() {
      _gender = 'Laki-laki';
      _genderHasil = '';
      _hasilBMI = null;
      _keterangan = "Masukkan Data Anda!!!";
      _warnaHasil = _primary;
    });
  }

  @override
  void dispose() {
    _bbController.dispose();
    _tbController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: _background,
      appBar: AppBar(
        title: const Text(
          'Kalkulator BMI',
          style: TextStyle(
            color: Colors.white,
            letterSpacing: 4,
            fontWeight: FontWeight.w700,
          ),
        ),
        centerTitle: true,
        elevation: 0,
        backgroundColor: _primary,
        leading: const Icon(Icons.accessibility, color: Colors.white),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(24, 24, 24, 32),
          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 560),
              child: Column(
                children: [
                  DropdownButtonFormField<String>(
                    value: _gender,
                    icon: const Icon(
                      Icons.keyboard_arrow_down_rounded,
                      color: _primary,
                    ),
                    decoration: _inputDecoration(
                      'Jenis Kelamin',
                      Icons.people_alt_rounded,
                    ),
                    items: const [
                      DropdownMenuItem(
                        value: 'Laki-laki',
                        child: Text('Laki-laki'),
                      ),
                      DropdownMenuItem(
                        value: 'Perempuan',
                        child: Text('Perempuan'),
                      ),
                    ],
                    onChanged: (nilai) {
                      setState(() {
                        _gender = nilai!;
                      });
                    },
                  ),
                  const SizedBox(height: 14),
                  TextField(
                    controller: _bbController,
                    keyboardType: const TextInputType.numberWithOptions(
                      decimal: true,
                    ),
                    decoration: _inputDecoration(
                      'Berat Badan (kg)',
                      Icons.monitor_weight_rounded,
                    ),
                  ),
                  const SizedBox(height: 14),
                  TextField(
                    controller: _tbController,
                    keyboardType: const TextInputType.numberWithOptions(
                      decimal: true,
                    ),
                    decoration: _inputDecoration(
                      'Tinggi Badan (cm)',
                      Icons.height_rounded,
                    ),
                  ),
                  const SizedBox(height: 22),
                  Row(
                    children: [
                      Expanded(
                        child: ElevatedButton.icon(
                          onPressed: _hitungBMI,
                          icon: const Icon(Icons.calculate_rounded),
                          style: ElevatedButton.styleFrom(
                            backgroundColor: _primary,
                            foregroundColor: Colors.white,
                            elevation: 3,
                            shadowColor: const Color(0x806C63FF),
                            padding: const EdgeInsets.symmetric(vertical: 18),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(14),
                            ),
                          ),
                          label: const Text(
                            'Hitung BMI',
                            style: TextStyle(fontWeight: FontWeight.w700),
                          ),
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: OutlinedButton.icon(
                          onPressed: _resetBMI,
                          icon: const Icon(Icons.refresh_rounded),
                          style: OutlinedButton.styleFrom(
                            foregroundColor: _primaryDark,
                            side: const BorderSide(
                              color: Color(0xFFDAD8FF),
                              width: 1.5,
                            ),
                            backgroundColor: Colors.white,
                            padding: const EdgeInsets.symmetric(vertical: 18),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(14),
                            ),
                          ),
                          label: const Text(
                            'Reset',
                            style: TextStyle(fontWeight: FontWeight.w700),
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 26),
                  const Align(
                    alignment: Alignment.centerLeft,
                    child: Text(
                      'HASIL PERHITUNGAN',
                      style: TextStyle(
                        color: Color(0xFF70758A),
                        letterSpacing: 2,
                        fontSize: 12,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),
                  const SizedBox(height: 12),
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.fromLTRB(24, 28, 24, 28),
                    decoration: BoxDecoration(
                      color: _card,
                      borderRadius: BorderRadius.circular(22),
                      border: Border.all(
                        color: _warnaHasil.withOpacity(0.28),
                        width: 2,
                      ),
                      boxShadow: const [
                        BoxShadow(
                          color: Color(0x140F172A),
                          blurRadius: 18,
                          offset: Offset(0, 8),
                        ),
                      ],
                    ),
                    child: Column(
                      children: [
                        Text(
                          _genderHasil == '' ? '' : 'BMI $_genderHasil',
                          style: const TextStyle(
                            fontSize: 14,
                            color: Color(0xFF70758A),
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        const SizedBox(height: 6),
                        Text(
                          _hasilBMI?.toStringAsFixed(1) ?? '--',
                          style: TextStyle(
                            fontSize: 56,
                            height: 1.1,
                            fontWeight: FontWeight.w800,
                            color: _warnaHasil,
                          ),
                        ),
                        const SizedBox(height: 12),
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 14,
                            vertical: 8,
                          ),
                          decoration: BoxDecoration(
                            color: _warnaHasil.withOpacity(0.10),
                            borderRadius: BorderRadius.circular(999),
                          ),
                          child: Text(
                            _keterangan,
                            textAlign: TextAlign.center,
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.w700,
                              color: _warnaHasil,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  InputDecoration _inputDecoration(String label, IconData icon) {
    return InputDecoration(
      labelText: label,
      labelStyle: const TextStyle(color: Color(0xFF70758A)),
      prefixIcon: Icon(icon, color: _primary),
      filled: true,
      fillColor: Colors.white,
      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 18),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(14),
        borderSide: const BorderSide(color: Color(0xFFE4E6F2)),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(14),
        borderSide: const BorderSide(color: _primary, width: 2),
      ),
    );
  }
}
