import 'package:material_ui/material_ui.dart';

class HalamanTentang extends StatelessWidget {
  const HalamanTentang({super.key});

  @override
  Widget build(BuildContext context) {
    final skema = Theme.of(context).colorScheme;
    final teks = Theme.of(context).textTheme;

    return Scaffold(
      appBar: AppBar(title: const Text('Tentang Aplikasi')),
      body: Center(
        // Batasi lebar agar tidak melar di layar lebar
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 720),
          child: ListView(
            children: [
              SizedBox(
                height: 180,
                child: Stack(
                  children: [
                    Positioned.fill(
                      child: ColoredBox(color: skema.primaryContainer),
                    ),
                    Positioned(
                      right: -20,
                      bottom: -24,
                      child: Icon(
                        Icons.travel_explore,
                        size: 160,
                        color: skema.primary.withValues(alpha: 0.2),
                      ),
                    ),
                    Positioned(
                      left: 20,
                      bottom: 20,
                      child: Text(
                        'Wisata Sumatera Utara',
                        style: teks.headlineSmall,
                      ),
                    ),
                  ],
                ),
              ),
              const ListTile(
                leading: Icon(Icons.map_outlined),
                title: Text('8 destinasi pilihan'),
                subtitle: Text('Alam, sejarah, dan pantai'),
              ),
              const ListTile(
                leading: Icon(Icons.devices),
                title: Text('Responsif'),
                subtitle: Text('Ponsel, tablet, dan layar lebar'),
              ),
              const ListTile(
                leading: Icon(Icons.info_outline),
                title: Text('Data contoh'),
                subtitle: Text('Harga tiket hanya ilustrasi'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}