import 'package:flutter/material.dart';

class CardContainer extends StatelessWidget {
  final int nomorUrut;
  final String imagePath;
  final String namaKetua;
  final String nimKetua;
  final String jabatanKetua;
  final String namaWakil;
  final String nimWakil;
  final String jabatanWakil;
  final String visi;
  final String isiVisi;
  final String misi;
  final String isiMisi;
  final bool isExpanded;
  final VoidCallback onDetailPressed;

  const CardContainer({
    super.key,
    required this.nomorUrut,
    required this.imagePath,
    required this.namaKetua,
    required this.nimKetua,
    required this.jabatanKetua,
    required this.namaWakil,
    required this.nimWakil,
    required this.jabatanWakil,
    required this.visi,
    required this.isiVisi,
    required this.misi,
    required this.isiMisi,
    required this.isExpanded,
    required this.onDetailPressed,
  });

  @override
  Widget build(BuildContext context) {
    return AnimatedContainer(
      duration: Duration(milliseconds: 300),
      width: 180,
      margin: EdgeInsets.symmetric(horizontal: 12, vertical: 16),
      padding: EdgeInsets.all(4),
      decoration: BoxDecoration(
        color: const Color.fromARGB(255, 247, 247, 247),
        borderRadius: BorderRadius.circular(4),
        border: Border.all(color: Color.fromARGB(134, 30, 109, 152), width: 1),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Text(
            'Nomor Urut: $nomorUrut',
            style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold),
          ),
          SizedBox(height: 8),
          ClipRRect(
            borderRadius: BorderRadius.circular(4),
            child: Image.asset(
              imagePath,
              width: 175,
              height: 150,
              fit: BoxFit.cover,
            ),
          ),
          SizedBox(height: 8),
          Text(
            'Ketua: $namaKetua',
            style: TextStyle(fontSize: 10, fontWeight: FontWeight.bold),
          ),
          Text(
            'NIM: $nimKetua',
            style: TextStyle(fontSize: 10, color: Colors.grey[700]),
          ),
          Text('Jabatan: $jabatanKetua', style: TextStyle(fontSize: 10)),
          SizedBox(height: 6),
          Text(
            'Wakil: $namaWakil',
            style: TextStyle(fontSize: 10, fontWeight: FontWeight.bold),
          ),
          Text(
            'NIM: $nimWakil',
            style: TextStyle(fontSize: 10, color: Colors.grey[700]),
          ),
          Text('Jabatan: $jabatanWakil', style: TextStyle(fontSize: 10)),
          SizedBox(height: 10),
          SizedBox(
            width: 130,
            height: 30,
            child: ElevatedButton(
              onPressed: onDetailPressed,
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.white,
                padding: EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(4),
                ),
              ),
              child: Text(
                '   Visi & Misi    ',
                style: TextStyle(
                  color: const Color.fromARGB(255, 42, 42, 42),
                  fontSize: 12,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ),
          if (isExpanded) ...[
            SizedBox(height: 10),
            Text(
              visi,
              style: TextStyle(
                fontSize: 12,
                color: Colors.black87,
                fontWeight: FontWeight.bold,
              ),
              textAlign: TextAlign.left,
            ),
            Text(
              isiVisi,
              style: TextStyle(fontSize: 12, color: Colors.black87),
              textAlign: TextAlign.left,
            ),
            Text(
              misi,
              style: TextStyle(
                fontSize: 12,
                color: Colors.black87,
                fontWeight: FontWeight.bold,
              ),
              textAlign: TextAlign.left,
            ),
            Text(
              isiMisi,
              style: TextStyle(fontSize: 12, color: Colors.black87),
              textAlign: TextAlign.left,
            ),
          ],
          SizedBox(height: 12),
          SizedBox(
            width: 130,
            height: 30,
            child: ElevatedButton(
              onPressed: () {
                showDialog(
                  context: context,
                  builder: (BuildContext context) {
                    return AlertDialog(
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                      title: Text('Konfirmasi Pilihan'),
                      content: Text(
                        'Apakah kamu yakin ingin memilih kandidat ini?',
                      ),
                      actionsAlignment: MainAxisAlignment.spaceBetween,
                      actions: [
                        TextButton(
                          onPressed: () {
                            Navigator.of(context).pop();
                          },
                          child: Text('Batal'),
                        ),
                        ElevatedButton(
                          onPressed: () {
                            Navigator.of(context).pop();

                            showDialog(
                              context: context,
                              builder: (BuildContext context) {
                                return AlertDialog(
                                  title: Text('Berhasil Memilih'),
                                  content: Text('Kandidat berhasil dipilih'),
                                  actions: [
                                    TextButton(
                                      onPressed: () {
                                        Navigator.of(context).pop();
                                      },
                                      child: Text('OK'),
                                    ),
                                  ],
                                );
                              },
                            );
                          },
                          style: ElevatedButton.styleFrom(
                            
                          ),
                          child: Text('Pilih'),
                        ),
                      ],
                    );
                  },
                );
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: Color.fromARGB(255, 22, 179, 214),
                padding: EdgeInsets.symmetric(horizontal: 24, vertical: 8),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(4),
                ),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    'Pilih',
                    style: TextStyle(color: Colors.white, fontSize: 14),
                  ),
                  SizedBox(width: 8),
                  Icon(Icons.how_to_vote, color: Colors.white, size: 16),
                ],
              ),
            ),
          ),
          SizedBox(height: 12),
        ],
      ),
    );
  }
}
