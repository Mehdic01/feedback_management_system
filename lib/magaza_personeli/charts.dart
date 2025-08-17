import 'package:flutter/material.dart';
import 'package:syncfusion_flutter_charts/charts.dart';
import 'dashboard_model.dart'; // Dashboard model sınıfınızı buraya import edin.


class Charts extends StatefulWidget {
  @override
  _DashboardScreenState createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<Charts> {
  late Future<List<DashboardBilgi>> futureDashboardBilgi;

  @override
  void initState() {
    super.initState();
    futureDashboardBilgi = dashboardbilgileriAl(1, 1, "Ali Veli");
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Dashboard'),
      ),
      body: FutureBuilder<List<DashboardBilgi>>(
        future: futureDashboardBilgi,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return Center(child: CircularProgressIndicator());
          } else if (snapshot.hasError) {
            return Center(child: Text('Error: ${snapshot.error}'));
          } else if (!snapshot.hasData || snapshot.data!.isEmpty) {
            return Center(child: Text('No data available'));
          } else {
            List<DashboardBilgi> data = snapshot.data!;

            return Column(
              children: [
                ElevatedButton(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => DurumCharti(data: data[0]),
                      ),
                    );
                  },
                  child: Text('Geri Bildirim Durumları Grafiği'),
                ),
                ElevatedButton(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => PerMusCharti(data: data[0]),
                      ),
                    );
                  },
                  child: Text('Personel ve Müşteri Geri Bildirim Grafiği'),
                ),
              ],
            );
          }
        },
      ),
    );
  }
}

class DurumCharti extends StatelessWidget {
   DashboardBilgi data;
   DurumCharti({required this.data});

  @override
  Widget build(BuildContext context) {
    List<ChartData1> chartData = [
      ChartData1('Tamamlandı', data.totalTamamlandi,Colors.green),
      ChartData1('Taslak', data.totalTaslak,Colors.blue),
      ChartData1('İşleniyor', data.totalIsleniyor,Colors.yellowAccent),
    ];

    return SfCartesianChart(

      primaryXAxis: CategoryAxis(),
      primaryYAxis: NumericAxis(
        minimum: 0,
        maximum: data.magazaGeriBildirimSayisi.toDouble(),
        interval: (data.magazaGeriBildirimSayisi / 5).ceilToDouble(),
      ),
      title: ChartTitle(text: 'Geri Bildirim Durumları'),
      tooltipBehavior: TooltipBehavior(enable: true),
      series: <ChartSeries>[
        ColumnSeries<ChartData1, String>(
          isTrackVisible: true,
          dataSource: chartData,
          xValueMapper: (ChartData1 data, _) => data.x,
          yValueMapper: (ChartData1 data, _) => data.y,
          pointColorMapper: (ChartData1 data, _) => data.color,
          name: 'Geri Bildirimler',
          color: Colors.red,
          borderRadius: BorderRadius.circular(2),

        ),],

    );
  }
}
class ChartData1 {
  ChartData1(this.x, this.y, this.color);

  final String x;
  final int y;
  final Color color;
}

class PerMusCharti extends StatelessWidget {
   DashboardBilgi data;
   PerMusCharti({required this.data});

  @override
  Widget build(BuildContext context) {
    List<ChartData> chartData = [
      ChartData('Personel', data.kacAdetPersonel),
      ChartData('Müşteri', data.kacAdetMusteri),
    ];

    return SfCircularChart(
      legend: Legend(isVisible: true),
      tooltipBehavior: TooltipBehavior(enable: true),
      series: <CircularSeries>[
        PieSeries<ChartData, String>(
          dataSource: chartData,
          xValueMapper: (ChartData data, _) => data.x,
          yValueMapper: (ChartData data, _) => data.y,
          dataLabelMapper: (ChartData data, _) => '${data.x}: ${data.y}',
          dataLabelSettings: DataLabelSettings(isVisible: true),
        ),
      ],
    );
  }
}
class OranCharti extends StatelessWidget {
  final DashboardBilgi data;

  OranCharti({required this.data});

  @override
  Widget build(BuildContext context) {
    int tumMagazalarGeriBildirimSayisi = data.tumMagazalarGeriBildirimSayisi;
    int magazaGeriBildirimSayisi = data.magazaGeriBildirimSayisi;
    int magazaOran = ((magazaGeriBildirimSayisi / tumMagazalarGeriBildirimSayisi) * 100).round();
    int digerOran = 100 - magazaOran;

    List<ChartData> chartData = [
      ChartData('${data.personelAdSoyad}', magazaOran),
      ChartData('diğer mağazalar', digerOran),
    ];


    return SfCircularChart(
      title: ChartTitle(text: 'Mağaza ve Diğer Geri Bildirimler'),
      legend: Legend(isVisible: true),
      tooltipBehavior: TooltipBehavior(enable: true),

      series: <CircularSeries>[
        DoughnutSeries<ChartData, String>(
          dataSource: chartData,
          xValueMapper: (ChartData data, _) => data.x,
          yValueMapper: (ChartData data, _) => data.y,
          dataLabelMapper: (ChartData data, _) => '${data.x}: ${data.y.toStringAsFixed(2)}%',
          dataLabelSettings: DataLabelSettings(isVisible: true),

        ),
      ],
    );
  }
}



class ChartData {
  ChartData(this.x, this.y);
  final String x;
  final int y;

}

