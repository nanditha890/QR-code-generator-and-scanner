import 'package:flutter/material.dart';
import 'package:qr_code/qr_image.dart';
import 'package:qr_code/qr_scanner.dart';

class QrCode extends StatefulWidget {
  const QrCode({super.key});

  @override
  State<QrCode> createState() => _QrCodeState();
}

class _QrCodeState extends State<QrCode> {
  TextEditingController controller = TextEditingController();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("QR Code"), centerTitle: true),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Container(
            margin: EdgeInsets.all(20),
            child: TextField(
              controller: controller,
              decoration: InputDecoration(
                border: OutlineInputBorder(),
                labelText: 'Enter your Url',
              ),
            ),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => QrImage(controller: controller),
                ),
              );
            },
            child: Text("GENERATE QR CODE"),
          ),
          SizedBox(height: 20),
          ElevatedButton(onPressed: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => QrScanner(),
              ),
            );
          }, child: Text("SCAN QR CODE")),
        ],
      ),
    );
  }
}
