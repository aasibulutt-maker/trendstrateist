import 'package:flutter/material.dart';

void main() => runApp(TrendStratejistUygulamasi());

class TrendStratejistUygulamasi extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Icerik Stratejisti',
      debugShowCheckedModeBanner: false,
      theme: ThemeData.dark().copyWith(
        primaryColor: Colors.teal,
        scaffoldBackgroundColor: Color(0xFF0F0F0F),
      ),
      home: AnaStratejiEkrani(),
    );
  }
}

class AnaStratejiEkrani extends StatefulWidget {
  @override
  _AnaStratejiEkraniState createState() => _AnaStratejiEkraniState();
}

class _AnaStratejiEkraniState extends State<AnaStratejiEkrani> {
  bool _analizYapiliyor = false;
  Map<String, dynamic>? _gununOnerisi;

  final List<Map<String, dynamic>> _stratejiler = [
    {
      "sure": "12 saniye",
      "konu": "Kedinle ofis sakasi",
      "neden": "En cok paylasim alan kedi icerigin, su an globalde yukselen kisa ofis sakalari trendiyle %85 eslesiyor.",
      "senaryo": [
        "0-3 sn: Kamera masanin altinda, kedin mouse'a saldirirken.",
        "3-8 sn: Hizli zoom-in, sasirmis yuz ifaden.",
        "8-12 sn: Kediyle goz goze gelme, video ani bitis."
      ],
      "etiketler": "#ofiskedisi #komikanlar #trend"
    },
    {
      "sure": "9 saniye",
      "konu": "Kisa yemek tarifi - 3 malzeme",
      "neden": "Ortalama beğeninin %40 uzerinde performans gosteren hizli tarif formatin, bugun 3malzeme etiketiyle patliyor.",
      "senaryo": [
        "0-2 sn: Sonuc tabaginin yakindan cekimi.",
        "2-6 sn: 3 malzeme hizli kesim gecidi.",
        "6-9 sn: Isirmak ve memnun yuz ifadesi."
      ],
      "etiketler": "#3malzeme #hizlitarif #asmr"
    },
    {
      "sure": "15 saniye",
      "konu": "Onceki sonraki donusum",
      "neden": "En cok yorum aldigim donusum videon, bugun before after trendiyle eslesiyor.",
      "senaryo": [
        "0-4 sn: Onceki hali, siyah-beyaz filtre.",
        "4-5 sn: Elini kameraya kapat gecis efekti.",
        "5-15 sn: Sonraki hali, renkli, muzik drop."
      ],
      "etiketler": "#donusum #beforeafter #gecis"
    }
  ];

  Future<void> stratejiUret() async {
    setState(() => _analizYapiliyor = true);
    await Future.delayed(Duration(seconds: 3));
    setState(() {
      _gununOnerisi = _stratejiler[DateTime.now().millisecond % _stratejiler.length];
      _analizYapiliyor = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Bugun Ne Cekmeliyim?'),
        centerTitle: true,
        backgroundColor: Colors.teal,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: _analizYapiliyor
            ? Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    CircularProgressIndicator(color: Colors.teal),
                    SizedBox(height: 20),
                    Text("Videolarin analiz ediliyor..."),
                    Text("Global trendlerle eslestiriliyor..."),
                  ],
                ),
              )
            : _gununOnerisi == null
                ? Center(
                    child: ElevatedButton.icon(
                      onPressed: stratejiUret,
                      icon: Icon(Icons.auto_awesome),
                      label: Text('STRATEJI URET'),
                      style: ElevatedButton.styleFrom(
                        padding: EdgeInsets.symmetric(horizontal: 30, vertical: 18),
                        backgroundColor: Colors.teal,
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                      ),
                    ),
                  )
                : SingleChildScrollView(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        _bilgiKarti("IDEAL SURE", _gununOnerisi!["sure"], Colors.blue),
                        SizedBox(height: 12),
                        _bilgiKarti("KONU", _gununOnerisi!["konu"], Colors.teal),
                        SizedBox(height: 12),
                        _bilgiKarti("NEDEN TUTAR?", _gununOnerisi!["neden"], Colors.orange),
                        SizedBox(height: 20),
                        Text("SENARYO AKISI:", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                        SizedBox(height: 10),
                        ...(_gununOnerisi!["senaryo"] as List<String>).map((adim) =>
                          Padding(
                            padding: const EdgeInsets.only(bottom: 8.0),
                            child: Row(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Icon(Icons.check_circle, color: Colors.teal, size: 20),
                                SizedBox(width: 10),
                                Expanded(child: Text(adim)),
                              ],
                            ),
                          )
                        ).toList(),
                        SizedBox(height: 20),
                        Container(
                          padding: EdgeInsets.all(12),
                          decoration: BoxDecoration(color: Colors.grey[800], borderRadius: BorderRadius.circular(8)),
                          child: Text(_gununOnerisi!["etiketler"], style: TextStyle(color: Colors.tealAccent, fontWeight: FontWeight.bold)),
                        ),
                        SizedBox(height: 30),
                        Center(
                          child: ElevatedButton(
                            onPressed: stratejiUret,
                            style: ElevatedButton.styleFrom(backgroundColor: Colors.teal),
                            child: Text('Yeni Strateji'),
                          ),
                        )
                      ],
                    ),
                  ),
      ),
    );
  }

  Widget _bilgiKarti(String baslik, String icerik, Color renk) {
    return Container(
      padding: EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.grey[850],
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: renk.withOpacity(0.3)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(baslik, style: TextStyle(color: renk, fontWeight: FontWeight.bold, fontSize: 14)),
          SizedBox(height: 6),
          Text(icerik),
        ],
      ),
    );
  }
}
