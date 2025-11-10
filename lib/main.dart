import 'package:flutter/material.dart';
import 'package:projetojojo/pages/tela_precricao.dart';
import 'pages/tela_busca_crm.dart';

void main() {
  runApp(const AppSaude());
}

class AppSaude extends StatelessWidget {
  const AppSaude({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Sistema de Saúde',
      theme: ThemeData(primarySwatch: Colors.teal),
      home: const TelaPrincipal(),
    );
  }
}

class TelaPrincipal extends StatefulWidget {
  const TelaPrincipal({super.key});

  @override
  State<TelaPrincipal> createState() => _TelaPrincipalState();
}

class _TelaPrincipalState extends State<TelaPrincipal> {
  int indice = 0;

  final telas = const [
    TelaBuscaCrm(),
    TelaPrescricao(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(child: telas[indice]),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: indice,
        selectedItemColor: Colors.teal,
        unselectedItemColor: Colors.grey,
        onTap: (i) => setState(() => indice = i),
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.person_search),
            label: "Médicos",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.medication),
            label: "Medicamentos",
          ),
        ],
      ),
    );
  }
}
