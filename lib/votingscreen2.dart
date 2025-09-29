import 'package:flutter/material.dart';
import 'package:voting/assets.dart';
import 'package:voting/widget/custom_card1.dart';

class VotingScreen2 extends StatefulWidget {
  const VotingScreen2({super.key});

  @override
  State<VotingScreen2> createState() => _VotingScreen2State();
}

class _VotingScreen2State extends State<VotingScreen2> {
  bool isExpanded1 = false;
  bool isExpanded2 = false;
  bool isExpanded3 = false;
  bool isExpanded4 = false;
  bool isExpanded5 = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        title: Text(
          'Voting paslon',
          style: TextStyles.body.copyWith(
            fontSize: 20,
            fontWeight: FontWeight.w600,
            color: Colors.black,
          ),
        ),
        centerTitle: true,
        elevation: 0,
      ),
      body: SingleChildScrollView(
        scrollDirection: Axis.vertical,
        child: _VotingUi(context),
      ),
    );
  }

  Widget _VotingUi(BuildContext context) {
    return SafeArea(
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              CardContainer(
                nomorUrut: 1,
                imagePath:
                    'assets/images/WhatsApp Image 2025-09-29 at 22.09.22_0dcbff85.jpg',
                namaKetua: 'Matthew Heydemans',
                nimKetua: '240211060060',
                jabatanKetua: 'Ketua',
                namaWakil: 'Glory Manurung',
                nimWakil: '240211060037',
                jabatanWakil: 'Wakil',
                visi: 'Anjay',
                isiVisi: 'Anjaykan JTE',
                misi: 'Jangan Anjay',
                isiMisi: 'Jangan Anjaykan JTE',
                isExpanded: isExpanded1,
                onDetailPressed: () {
                  setState(() {
                    isExpanded1 = !isExpanded1;
                  });
                },
              ),
              CardContainer(
                nomorUrut: 2,
                imagePath:
                    'assets/images/WhatsApp Image 2025-09-29 at 22.09.22_0dcbff85.jpg',
                namaKetua: 'Matthew Heydemans',
                nimKetua: '240211060060',
                jabatanKetua: 'Ketua',
                namaWakil: 'Glory Manurung',
                nimWakil: '240211060037',
                jabatanWakil: 'Wakil',
                visi: 'Rawr',
                isiVisi: 'Suka Sigma',
                misi: 'Warnakan JTE',
                isiMisi: 'Biar Berwarna Warni',
                isExpanded: isExpanded2,
                onDetailPressed: () {
                  setState(() {
                    isExpanded2 = !isExpanded2;
                  });
                },
              ),
            ],
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              CardContainer(
                nomorUrut: 3,
                imagePath:
                    'assets/images/WhatsApp Image 2025-09-29 at 22.09.22_0dcbff85.jpg',
                namaKetua: 'Matthew Heydemans',
                nimKetua: '240211060060',
                jabatanKetua: 'Ketua',
                namaWakil: 'Glory Manurung',
                nimWakil: '240211060037',
                jabatanWakil: 'Wakil',
                visi: 'Halo',
                isiVisi: 'Suka Halo',
                misi: 'Warnakan Halo',
                isiMisi: 'Biar Berwarna Warni Halo',
                isExpanded: isExpanded3,
                onDetailPressed: () {
                  setState(() {
                    isExpanded3 = !isExpanded3;
                  });
                },
              ),
              CardContainer(
                nomorUrut: 4,
                imagePath:
                    'assets/images/WhatsApp Image 2025-09-29 at 22.09.22_0dcbff85.jpg',
                namaKetua: 'Matthew Heydemans',
                nimKetua: '240211060060',
                jabatanKetua: 'Ketua',
                namaWakil: 'Glory Manurung',
                nimWakil: '240211060037',
                jabatanWakil: 'Wakil',
                visi: 'Holla',
                isiVisi: 'Suka Holla',
                misi: 'Warnakan Holla',
                isiMisi: 'Biar Berwarna Warni Holla',
                isExpanded: isExpanded4,
                onDetailPressed: () {
                  setState(() {
                    isExpanded4 = !isExpanded4;
                  });
                },
              ),
            ],
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              CardContainer(
                nomorUrut: 5,
                imagePath:
                    'assets/images/WhatsApp Image 2025-09-29 at 22.09.22_0dcbff85.jpg',
                namaKetua: 'Matthew Heydemans',
                nimKetua: '240211060060',
                jabatanKetua: 'Ketua',
                namaWakil: 'Glory Manurung',
                nimWakil: '240211060037',
                jabatanWakil: 'Wakil',
                visi: 'Anjay',
                isiVisi: 'Anjaykan JTE',
                misi: 'Jangan Anjay',
                isiMisi: 'Jangan Anjaykan JTE',
                isExpanded: isExpanded5,
                onDetailPressed: () {
                  setState(() {
                    isExpanded5 = !isExpanded5;
                  });
                },
              ),
            ],
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              ElevatedButton(
                onPressed: () {
                  showDialog(
                    context: context,
                    builder:
                        (context) => AlertDialog(
                          title: const Text('Konfirmasi'),
                          content: const Text(
                            'Yakin tidak ingin memilih paslon manapun?',
                          ),
                          actions: [
                            TextButton(
                              onPressed: () => Navigator.pop(context),
                              child: const Text('Batal'),
                            ),
                            TextButton(
                              onPressed: () {
                                Navigator.pop(context);
                                ScaffoldMessenger.of(context).showSnackBar(
                                  const SnackBar(
                                    content: Text(
                                      'Anda memilih untuk tidak memilih.',
                                    ),
                                    backgroundColor: Colors.red,
                                  ),
                                );
                              },
                              child: const Text('Yakin'),
                            ),
                          ],
                        ),
                  );
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.red.withOpacity(0.6),
                  padding: const EdgeInsets.symmetric(
                    vertical: 16.0,
                    horizontal: 20.0,
                  ),
                  elevation: 0,
                ),
                child: Text(
                  'Tidak Memilih',
                  style: TextStyles.body.copyWith(
                    color: Colors.white,
                    fontSize: 16.0,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
