import 'package:flutter/material.dart';

class DemoApp extends StatelessWidget {
  const DemoApp({super.key});

  @override
  Widget build(BuildContext context) => MaterialApp(
        debugShowCheckedModeBanner: false,
        title: 'SIAB - Demo Offline',
        theme: ThemeData(
          useMaterial3: true,
          colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF2563EB)),
          scaffoldBackgroundColor: const Color(0xFFF4F7FB),
        ),
        home: const DemoLoginScreen(),
      );
}

enum DemoRole { admin, teacher, parent }

class DemoLoginScreen extends StatelessWidget {
  const DemoLoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(24),
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 440),
              child: Column(
                children: [
                  const CircleAvatar(
                    radius: 42,
                    backgroundColor: Color(0xFFDBEAFE),
                    child: Icon(Icons.school_rounded, size: 46, color: Color(0xFF1D4ED8)),
                  ),
                  const SizedBox(height: 18),
                  const Text('MTs Sunan Gunung Jati',
                      textAlign: TextAlign.center,
                      style: TextStyle(fontSize: 23, fontWeight: FontWeight.w800)),
                  const SizedBox(height: 6),
                  const Text('Sistem Presensi Digital Siswa',
                      style: TextStyle(color: Colors.blueGrey)),
                  const SizedBox(height: 24),
                  Container(
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: const Color(0xFFFFF7DB),
                      borderRadius: BorderRadius.circular(14),
                    ),
                    child: const Row(
                      children: [
                        Icon(Icons.offline_bolt, color: Color(0xFF9A6700)),
                        SizedBox(width: 10),
                        Expanded(
                          child: Text(
                            'MODE DEMO OFFLINE — data contoh sahaja. Tidak perlu Supabase, Firebase atau internet.',
                            style: TextStyle(fontSize: 12, color: Color(0xFF704D00)),
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 24),
                  const Align(
                    alignment: Alignment.centerLeft,
                    child: Text('Pilih peranan untuk melihat demo',
                        style: TextStyle(fontWeight: FontWeight.w700, fontSize: 16)),
                  ),
                  const SizedBox(height: 12),
                  _RoleButton(
                    icon: Icons.admin_panel_settings,
                    title: 'Admin / Petugas Gerbang',
                    subtitle: 'Dashboard pemindai QR dan ringkasan presensi',
                    color: const Color(0xFF1D4ED8),
                    onTap: () => _open(context, DemoRole.admin),
                  ),
                  const SizedBox(height: 12),
                  _RoleButton(
                    icon: Icons.co_present,
                    title: 'Guru / Wali Kelas',
                    subtitle: 'Dashboard kelas, daftar siswa dan presensi',
                    color: const Color(0xFF047857),
                    onTap: () => _open(context, DemoRole.teacher),
                  ),
                  const SizedBox(height: 12),
                  _RoleButton(
                    icon: Icons.family_restroom,
                    title: 'Orang Tua / Wali Murid',
                    subtitle: 'Portal orang tua menggunakan NIS contoh',
                    color: const Color(0xFF7C3AED),
                    onTap: () => _open(context, DemoRole.parent),
                  ),
                  const SizedBox(height: 22),
                  const Text(
                    'Akses demo tanpa email, kata sandi, atau NIS asli.',
                    textAlign: TextAlign.center,
                    style: TextStyle(color: Colors.blueGrey, fontSize: 12),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  static void _open(BuildContext context, DemoRole role) {
    Navigator.of(context).push(MaterialPageRoute(
      builder: (_) => DemoDashboardScreen(role: role),
    ));
  }
}

class _RoleButton extends StatelessWidget {
  const _RoleButton({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.color,
    required this.onTap,
  });
  final IconData icon;
  final String title;
  final String subtitle;
  final Color color;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) => Card(
        elevation: 0,
        color: Colors.white,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
        child: InkWell(
          borderRadius: BorderRadius.circular(18),
          onTap: onTap,
          child: Padding(
            padding: const EdgeInsets.all(17),
            child: Row(
              children: [
                CircleAvatar(
                  radius: 25,
                  backgroundColor: color.withValues(alpha: .10),
                  child: Icon(icon, color: color),
                ),
                const SizedBox(width: 14),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(title, style: const TextStyle(fontWeight: FontWeight.w800)),
                      const SizedBox(height: 4),
                      Text(subtitle,
                          style: const TextStyle(fontSize: 12, color: Colors.blueGrey)),
                    ],
                  ),
                ),
                const Icon(Icons.chevron_right, color: Colors.blueGrey),
              ],
            ),
          ),
        ),
      );
}

class DemoDashboardScreen extends StatefulWidget {
  const DemoDashboardScreen({super.key, required this.role});
  final DemoRole role;

  @override
  State<DemoDashboardScreen> createState() => _DemoDashboardScreenState();
}

class _DemoDashboardScreenState extends State<DemoDashboardScreen> {
  int _tab = 0;
  int _scans = 18;
  final List<String> _statuses = ['Hadir', 'Terlambat', 'Sakit', 'Izin', 'Alfa'];

  String get _title => switch (widget.role) {
        DemoRole.admin => 'Dashboard Petugas',
        DemoRole.teacher => 'Dashboard Guru',
        DemoRole.parent => 'Portal Orang Tua',
      };

  @override
  Widget build(BuildContext context) {
    final isParent = widget.role == DemoRole.parent;
    final isAdmin = widget.role == DemoRole.admin;
    return Scaffold(
      appBar: AppBar(
        title: Text(_title, style: const TextStyle(fontWeight: FontWeight.w800)),
        actions: [
          IconButton(
            tooltip: 'Keluar demo',
            onPressed: () => Navigator.of(context).popUntil((r) => r.isFirst),
            icon: const Icon(Icons.logout),
          )
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(18),
        children: [
          Container(
            padding: const EdgeInsets.all(18),
            decoration: BoxDecoration(
              gradient: const LinearGradient(
                colors: [Color(0xFF1E40AF), Color(0xFF3B82F6)],
              ),
              borderRadius: BorderRadius.circular(20),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(isParent ? 'Selamat datang, Orang Tua!' : isAdmin ? 'Petugas Gerbang' : 'Selamat datang, Bapak/Ibu Guru',
                    style: const TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold)),
                const SizedBox(height: 6),
                Text(isParent ? 'Akun contoh • NIS 2026001' : isAdmin ? 'Pemindaian kehadiran siswa' : 'Kelas VII A • Tahun Ajaran 2026/2027',
                    style: const TextStyle(color: Colors.white70)),
                const SizedBox(height: 14),
                const Text('DEMO OFFLINE', style: TextStyle(color: Colors.white, letterSpacing: 1.4, fontWeight: FontWeight.w800, fontSize: 11)),
              ],
            ),
          ),
          const SizedBox(height: 18),
          if (isAdmin) ...[
            _StatsGrid(items: [
              _Stat('Dipindai hari ini', '$_scans', Icons.qr_code_scanner, Colors.blue),
              const _Stat('Hadir', '142', Icons.check_circle, Colors.green),
              const _Stat('Terlambat', '8', Icons.schedule, Colors.orange),
              const _Stat('Belum hadir', '12', Icons.person_off, Colors.red),
            ]),
            const SizedBox(height: 18),
            FilledButton.icon(
              onPressed: () => setState(() => _scans++),
              icon: const Icon(Icons.qr_code_scanner),
              label: const Text('Simulasikan pemindaian QR'),
            ),
            const SizedBox(height: 8),
            const Text('Pemindai kamera asli memerlukan konfigurasi aplikasi penuh. Tombol ini hanya menambah hitungan contoh.',
                style: TextStyle(color: Colors.blueGrey, fontSize: 12)),
          ] else if (widget.role == DemoRole.teacher) ...[
            const _StatsGrid(items: [
              _Stat('Total siswa', '32', Icons.groups, Colors.blue),
              _Stat('Hadir', '27', Icons.check_circle, Colors.green),
              _Stat('Sakit / Izin', '3', Icons.medical_services, Colors.orange),
              _Stat('Alfa', '2', Icons.person_off, Colors.red),
            ]),
            const SizedBox(height: 18),
            _section('Daftar Presensi Kelas VII A'),
            ..._students.map((s) => _StudentTile(
                  name: s.$1,
                  nis: s.$2,
                  status: _statuses[_students.indexOf(s) % _statuses.length],
                )),
            const SizedBox(height: 12),
            OutlinedButton.icon(
              onPressed: () => _message('Perubahan presensi hanya simulasi demo.'),
              icon: const Icon(Icons.edit_calendar),
              label: const Text('Simulasi edit presensi'),
            ),
            OutlinedButton.icon(
              onPressed: () => _message('Contoh: 2 surat menunggu persetujuan.'),
              icon: const Icon(Icons.mark_email_unread),
              label: const Text('Lihat persetujuan surat'),
            ),
          ] else ...[
            _section('Informasi Siswa'),
            const _InfoRow('Nama', 'Ahmad Fauzan'),
            const _InfoRow('NIS', '2026001'),
            const _InfoRow('Kelas', 'VII A'),
            const SizedBox(height: 18),
            _StatsGrid(items: [
              const _Stat('Hadir bulan ini', '18', Icons.check_circle, Colors.green),
              const _Stat('Terlambat', '1', Icons.schedule, Colors.orange),
              const _Stat('Sakit', '1', Icons.medical_services, Colors.blue),
              const _Stat('Izin', '0', Icons.event_note, Colors.purple),
            ]),
            const SizedBox(height: 18),
            _section('Presensi Hari Ini'),
            const _InfoRow('Status', 'Hadir'),
            const _InfoRow('Waktu masuk', '07:02 WIB'),
            const _InfoRow('Waktu pulang', 'Belum tercatat'),
            const SizedBox(height: 14),
            FilledButton.icon(
              onPressed: () => _message('Form pengajuan surat contoh (tidak dikirim).'),
              icon: const Icon(Icons.post_add),
              label: const Text('Ajukan surat sakit / izin (demo)'),
            ),
            OutlinedButton.icon(
              onPressed: () => _message('Tidak ada pengumuman baru dalam data contoh.'),
              icon: const Icon(Icons.notifications),
              label: const Text('Pengumuman sekolah'),
            ),
          ],
          const SizedBox(height: 22),
          const Center(
            child: Text('Data fiktif untuk pratinjau antarmuka • Tidak terhubung ke sekolah',
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 11, color: Colors.blueGrey)),
          ),
        ],
      ),
      bottomNavigationBar: NavigationBar(
        selectedIndex: _tab,
        onDestinationSelected: (v) => setState(() => _tab = v),
        destinations: const [
          NavigationDestination(icon: Icon(Icons.dashboard), label: 'Beranda'),
          NavigationDestination(icon: Icon(Icons.people), label: 'Pengguna'),
          NavigationDestination(icon: Icon(Icons.notifications), label: 'Notifikasi'),
        ],
      ),
    );
  }

  Widget _section(String title) => Padding(
        padding: const EdgeInsets.only(bottom: 10),
        child: Text(title, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w800)),
      );

  void _message(String message) {
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(message)));
  }
}

class _StatsGrid extends StatelessWidget {
  const _StatsGrid({required this.items});
  final List<_Stat> items;

  @override
  Widget build(BuildContext context) => GridView.count(
        crossAxisCount: 2,
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        mainAxisSpacing: 10,
        crossAxisSpacing: 10,
        childAspectRatio: 1.65,
        children: items.map((s) => Container(
          padding: const EdgeInsets.all(13),
          decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(16)),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Icon(s.icon, color: s.color),
              Text(s.value, style: const TextStyle(fontSize: 22, fontWeight: FontWeight.w900)),
              Text(s.label, style: const TextStyle(fontSize: 11, color: Colors.blueGrey)),
            ],
          ),
        )).toList(),
      );
}

class _Stat {
  const _Stat(this.label, this.value, this.icon, this.color);
  final String label;
  final String value;
  final IconData icon;
  final Color color;
}

class _StudentTile extends StatelessWidget {
  const _StudentTile({required this.name, required this.nis, required this.status});
  final String name;
  final String nis;
  final String status;

  @override
  Widget build(BuildContext context) {
    final color = status == 'Hadir' ? Colors.green : status == 'Terlambat' ? Colors.orange : Colors.red;
    return Card(
      color: Colors.white,
      elevation: 0,
      child: ListTile(
        leading: const CircleAvatar(child: Icon(Icons.person)),
        title: Text(name, style: const TextStyle(fontWeight: FontWeight.w700)),
        subtitle: Text('NIS: $nis'),
        trailing: Container(
          padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 5),
          decoration: BoxDecoration(color: color.withValues(alpha: .10), borderRadius: BorderRadius.circular(20)),
          child: Text(status, style: TextStyle(color: color, fontSize: 11, fontWeight: FontWeight.w700)),
        ),
      ),
    );
  }
}

class _InfoRow extends StatelessWidget {
  const _InfoRow(this.label, this.value);
  final String label;
  final String value;
  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.symmetric(vertical: 7),
    child: Row(children: [
      SizedBox(width: 125, child: Text(label, style: const TextStyle(color: Colors.blueGrey))),
      Expanded(child: Text(value, style: const TextStyle(fontWeight: FontWeight.w700))),
    ]),
  );
}

const _students = <(String, String)>[
  ('Ahmad Fauzan', '2026001'),
  ('Siti Aisyah', '2026002'),
  ('Muhammad Rizki', '2026003'),
  ('Nurul Hidayah', '2026004'),
  ('Dimas Pratama', '2026005'),
  ('Putri Amelia', '2026006'),
];
