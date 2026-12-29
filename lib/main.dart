import 'package:material_ui/material_ui.dart';

void main() => runApp(
  const MaterialApp(debugShowCheckedModeBanner: false, home: InfoScreen()),
);

class InfoScreen extends StatelessWidget {
  const InfoScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.indigo[50],
      appBar: AppBar(title: const Text('Personal Info')),
      body: const SafeArea(
        child: SingleChildScrollView(
          padding: EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Center(
                child: CircleAvatar(
                  radius: 60,
                  backgroundImage: AssetImage('assets/me.jpg'),
                ),
              ),
              SizedBox(height: 12),
              Text(
                'AMARESWARAPU RAMPRASANNAKUMAR',
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
              ),
              SizedBox(height: 16),
              Text('Skills', style: TextStyle(fontSize: 18)),
              Wrap(
                spacing: 8,
                children: [
                  Chip(label: Text('Dart')),
                  Chip(label: Text('Flutter')),
                  Chip(label: Text('Git')),
                ],
              ),
              SizedBox(height: 16),
              Text('Contact', style: TextStyle(fontSize: 18)),
              Card(
                child: ListTile(
                  leading: Icon(Icons.email),
                  title: Text('aramprasannakumar@gmail.com'),
                ),
              ),
              Card(
                child: ListTile(
                  leading: Icon(Icons.phone),
                  title: Text('+91 0000000000'),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
