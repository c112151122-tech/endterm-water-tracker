import 'package:flutter/material.dart';

void main() {
  runApp(WaterTrackerApp());
}

class WaterTrackerApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: '飲水追蹤器',
      theme: ThemeData(primarySwatch: Colors.blue),
      home: WaterTrackerHomePage(),
    );
  }
}

class WaterTrackerHomePage extends StatefulWidget {
  @override
  _WaterTrackerHomePageState createState() => _WaterTrackerHomePageState();
}

class _WaterTrackerHomePageState extends State<WaterTrackerHomePage> {
  // 控制器：獲取輸入框數值
  final TextEditingController _ageController = TextEditingController();
  final TextEditingController _weightController = TextEditingController();
  final TextEditingController _drinkController = TextEditingController();

  double _dailyGoal = 0;
  double _currentWater = 0;
  String _gender = '男';

  // 計算目標水量邏輯
  void _calculateGoal() {
    double weight = double.tryParse(_weightController.text) ?? 0;
    int age = int.tryParse(_ageController.text) ?? 0;
    double factor = 30;

    if (age < 30) factor = 40;
    else if (age <= 55) factor = 35;

    setState(() {
      _dailyGoal = weight * factor;
      if (_gender == '男') _dailyGoal += 200;
    });
  }

  // 增加飲水紀錄
  void _addWater() {
    double amount = double.tryParse(_drinkController.text) ?? 0;
    setState(() {
      _currentWater += amount;
      _drinkController.clear(); // 清空輸入框
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('個人化飲水追蹤')),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(20.0),
        child: Column(
          children: [
            // 第一部分：個人資料設定
            Card(
              elevation: 4,
              child: Padding(
                padding: EdgeInsets.all(16.0),
                child: Column(
                  children: [
                    Row(
                      children: [
                        Text("性別："),
                        Radio(value: '男', groupValue: _gender, onChanged: (val) => setState(() => _gender = val!)),
                        Text("男"),
                        Radio(value: '女', groupValue: _gender, onChanged: (val) => setState(() => _gender = val!)),
                        Text("女"),
                      ],
                    ),
                    TextField(controller: _ageController, decoration: InputDecoration(labelText: "年齡"), keyboardType: TextInputType.number),
                    TextField(controller: _weightController, decoration: InputDecoration(labelText: "體重 (kg)"), keyboardType: TextInputType.number),
                    SizedBox(height: 10),
                    ElevatedButton(onPressed: _calculateGoal, child: Text("計算每日目標")),
                  ],
                ),
              ),
            ),

            SizedBox(height: 20),

            // 第二部分：進度顯示
            if (_dailyGoal > 0) ...[
              Text("每日目標: ${_dailyGoal.toInt()} ml", style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
              SizedBox(height: 10),
              LinearProgressIndicator(
                value: _currentWater / _dailyGoal,
                minHeight: 20,
                backgroundColor: Colors.grey[300],
                valueColor: AlwaysStoppedAnimation<Color>(Colors.blue),
              ),
              Text("\n已喝: ${_currentWater.toInt()} ml / 剩餘: ${(_dailyGoal - _currentWater).clamp(0, double.infinity).toInt()} ml"),

              Divider(height: 40),

              // 第三部分：自定義喝水量
              Row(
                children: [
                  Expanded(
                    child: TextField(
                      controller: _drinkController,
                      decoration: InputDecoration(labelText: "喝了多少 ml?", border: OutlineInputBorder()),
                      keyboardType: TextInputType.number,
                    ),
                  ),
                  SizedBox(width: 10),
                  ElevatedButton(
                    onPressed: _addWater,
                    child: Text("紀錄"),
                    style: ElevatedButton.styleFrom(padding: EdgeInsets.symmetric(vertical: 15)),
                  ),
                ],
              ),
            ],
          ],
        ),
      ),
    );
  }
}3