import 'package:flutter/material.dart';

class InviteSection extends StatelessWidget {
  final dynamic family;

  const InviteSection({super.key, required this.family});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        _buildInviteCard(context),
        const SizedBox(height: 20),
        _buildQRCard(context),
      ],
    );
  }

  Widget _buildInviteCard(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        gradient: const LinearGradient(colors: [Color(0xFFE0BBE4), Color(0xFFD4A5D4)]),
        borderRadius: BorderRadius.circular(30),
      ),
      child: Column(
        children: [
          const Icon(Icons.mail_outline, color: Colors.white, size: 40),
          const SizedBox(height: 12),
          const Text("Invitar por Email", style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 18)),
          const SizedBox(height: 16),
          TextField(
            decoration: InputDecoration(
              hintText: "email@familia.com",
              filled: true,
              fillColor: Colors.white,
              border: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: BorderSide.none),
            ),
          ),
          const SizedBox(height: 12),
          ElevatedButton(
            onPressed: () {},
            style: ElevatedButton.styleFrom(backgroundColor: Colors.white, foregroundColor: Colors.purple),
            child: const Text("Enviar Invitación"),
          )
        ],
      ),
    );
  }

  Widget _buildQRCard(BuildContext context) {
    final String inviteUrl = "https://tribu-app.com/join?code=${family['invite_code']}";
    final String qrUrl = "https://api.qrserver.com/v1/create-qr-code/?size=256x256&data=$inviteUrl";

    return Card(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
      child: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          children: [
            const Text("Código de la Familia", style: TextStyle(fontWeight: FontWeight.bold)),
            const SizedBox(height: 10),
            Text(family['invite_code'], style: const TextStyle(fontSize: 32, letterSpacing: 4, fontWeight: FontWeight.w900, color: Color(0xFFFFB4A2))),
            const SizedBox(height: 20),
            Image.network(qrUrl, height: 150),
            const SizedBox(height: 10),
            const Text("Escanea para unirte al instante", style: TextStyle(fontSize: 12, color: Colors.grey)),
          ],
        ),
      ),
    );
  }
}