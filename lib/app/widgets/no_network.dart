import 'package:flutter/material.dart';

class NoNetwork extends StatelessWidget {
  final Function? onInit;

  const NoNetwork({Key? key, required this.onInit}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.white,
      width: double.infinity,
      height: double.infinity,
      alignment: Alignment.center,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.wifi_off, size: 100, color: Color(0xffffca54)),
          SizedBox(height: 20),
          Text(
            "Terputus",
            style: TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.w500,
              color: Color(0xffffca54),
            ),
          ),
          SizedBox(height: 20),
          Container(
            margin: EdgeInsets.fromLTRB(20, 0, 20, 0),
            child: Text(
              "Maaf, koneksi internet tidak tersedia, periksa koneksi internet Anda dan coba lagi",
              style: TextStyle(color: Color(0xff777777)),
              textAlign: TextAlign.center,
            ),
          ),
          SizedBox(height: 30),
          Container(
            height: 52,
            width: 160,
            child: ElevatedButton(
              onPressed: () async {
                if (onInit != null) await onInit!();
              },
              child: Text("Muat Ulang", style: TextStyle(fontSize: 16)),
              style: ElevatedButton.styleFrom(
                backgroundColor: Color(0xffffca54),
              ),
            ),
          ),
        ],
      ),
    );
  }
}