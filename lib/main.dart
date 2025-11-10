import 'package:flutter/material.dart';
import 'package:audioplayers/audioplayers.dart';

final player=AudioPlayer()..setReleaseMode(ReleaseMode.loop);

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      home: const MyHomePage(),
    );
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key});

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {

  final tabs = [
    Screen1(),
    Screen2(),
    Screen3(),
    Screen4(),
  ];

  int previousIndex = 0;
  int currentIndex = 0;

  @override
  Widget build(BuildContext context) {
    //if (currentIndex == 0) player.play(AssetSource("1.mp3"));
    return Scaffold(
      appBar: AppBar(
        title: Text("我的自傳"),
        centerTitle: true,
        backgroundColor: Theme
            .of(context)
            .colorScheme
            .inversePrimary,
      ),
      body: tabs[currentIndex],
      bottomNavigationBar: BottomNavigationBar(
        type: BottomNavigationBarType.fixed,
        backgroundColor: Colors.blue,
        selectedItemColor: Colors.white,
        selectedFontSize: 18,
        unselectedFontSize: 14,
        iconSize: 30,
        currentIndex: currentIndex,
        items: [
          BottomNavigationBarItem(icon: currentIndex == 0 ? Image.asset(
            'assets/a1.png', width: 40, height: 40,) : Image.asset(
            'assets/a11.png', width: 30, height: 30,), label: "自我介紹",),
          BottomNavigationBarItem(icon: currentIndex == 1 ? Image.asset(
            'assets/a2.png', width: 40, height: 40,) : Image.asset(
            'assets/a21.png', width: 30, height: 30,), label: "學習歷程",),
          BottomNavigationBarItem(icon: currentIndex == 2 ? Image.asset(
            'assets/a3.jpg', width: 40, height: 40,) : Image.asset(
            'assets/a31.jpg', width: 30, height: 30,), label: "學習計畫",),
          BottomNavigationBarItem(icon: currentIndex == 3 ? Image.asset(
            'assets/a4.png', width: 40, height: 40,) : Image.asset(
            'assets/a41.png', width: 30, height: 30,), label: "專業方向",),
        ],
        onTap: (index) {
          setState(() {
            previousIndex = currentIndex;
            currentIndex = index;
            if (index == 0) {
              if (previousIndex == currentIndex) player.resume();
              player.stop();
              //player.play(AssetSource("1.mp3"));
            }
            if (index == 1) {
              if (previousIndex == currentIndex) player.resume();
              player.stop();
              //player.play(AssetSource("2.mp3"));
            }
            if (index == 2) {
              if (previousIndex == currentIndex) player.resume();
              player.stop();
              //player.play(AssetSource("3.mp3"));
            }
            if (index == 3) {
              if (previousIndex == currentIndex) player.resume();
              player.stop();
              //player.play(AssetSource("4.mp3"));
            }
          });
        },
      ),
    );
  }
}

class Screen1 extends StatelessWidget {
  Screen1({super.key});

  String s1 = "我出生在一個溫暖的家庭，家中有父母、阿嬤和三個姐姐。父親從事消防相關工作，母親在家照顧阿嬤，而三位姐姐分別在準備銀行考試、餐飲業與食品科學相關行業工作。家人之間感情很好，也常彼此鼓勵，這樣的環境讓我從小學會體諒、責任與感恩。"
      "我從小就喜歡數學，因為在解題成功時會有滿滿的成就感，也培養了我冷靜思考的能力。到了國中，在電腦課接觸到Scratch與網頁設計後，我開始對程式設計產生興趣，享受把想法轉化為實際成果的過程。"
      "高中階段是我成長最多的時期，剛開始面對課業壓力時也曾感到迷惘，但透過不斷嘗試與調整，我逐漸找到屬於自己的步調。過程中學會了規劃、專注與堅持，也讓我更清楚自己想走的方向。"
      "我相信學習不只是為了成績，而是讓自己有能力解決問題。未來我希望能持續在資訊領域中探索，將興趣轉化為實力，並用所學創造有價值的成果。";

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Column(
        children: [
          //標題
          Padding(
            padding: EdgeInsets.fromLTRB(30, 20, 30, 20),
            child: Text("Who am I", style: TextStyle(fontSize: 32,
                fontWeight: FontWeight.bold),
            ),
          ),
          //自傳部分
          Container(
            padding: EdgeInsets.all(20),
            margin: EdgeInsets.fromLTRB(30, 0, 30, 30),
            decoration: BoxDecoration(
              border: Border.all(color: Colors.black, width: 3,),
              borderRadius: BorderRadius.circular(10),
              boxShadow: [
                BoxShadow(color: Colors.amberAccent, offset: Offset(6,6)),
              ],
            ),
            child: Text(s1, style: TextStyle(fontSize: 20,)),
          ),
          SizedBox(height: 15),
          Container(
            color: Colors.redAccent,
            child: Image.asset('assets/a1.png'),
            width: 200,
            height: 200,
          ),
          SizedBox(height: 25),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              Container(
                width: 150,
                height: 150,
                decoration: BoxDecoration(
                  border: Border.all(color: Colors.purple, width: 2, style: BorderStyle.solid),
                  borderRadius: BorderRadius.circular(30),
                  image: DecorationImage(image: AssetImage('assets/a2.png'), fit: BoxFit.cover),
                ),
              ),
              //SizedBox(width: 10,),
              Container(
                width: 150,
                height: 150,
                decoration: BoxDecoration(
                  border: Border.all(color: Colors.purple, width: 2, style: BorderStyle.solid),
                  borderRadius: BorderRadius.circular(30),
                  image: DecorationImage(image: AssetImage('assets/a3.jpg'), fit: BoxFit.cover),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class Screen2 extends StatelessWidget {
  Screen2({super.key});

  final TextStyle titleStyle = TextStyle(fontSize: 26, fontWeight: FontWeight.bold);
  final TextStyle bodyStyle = TextStyle(fontSize: 20, height: 1.6);

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Padding(
        padding: EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // === 國中時期 ===
            Text("國中時期", style: titleStyle),
            SizedBox(height: 10),
            Text(
              "我從小就對邏輯思考與數理推理充滿興趣，尤其在解題時那種找到答案的成就感，"
                  "讓我深刻體會到「用思考解決問題」的樂趣。國中時期，我在電腦課接觸到 Scratch 與網頁製作，"
                  "開始對程式設計產生興趣，也在課堂上常主動協助同學解決問題，這讓我萌生了未來投入資訊領域的想法。",
              style: bodyStyle,
            ),

            SizedBox(height: 25),

            // === 高中階段 ===
            Text("高中階段", style: titleStyle),
            SizedBox(height: 10),
            Text(
              "進入高中後，我選擇了與資訊相關的科系，逐步接觸電子學、程式設計與機器人控制等課程。"
                  "在學期間，我不僅學習專業知識，也透過比賽與證照訓練累積實作經驗。"
                  "雖然同時兼顧課業、幹部職務與競賽訓練的過程非常辛苦，但我學會了時間規劃與壓力管理，"
                  "也培養出自我挑戰與持續學習的能力。高三時參與的專題與科展，更讓我第一次將程式應用於實際問題解決，"
                  "奠定了我往人工智慧與資料分析方向發展的興趣。",
              style: bodyStyle,
            ),

            SizedBox(height: 25),

            // === 大學階段 ===
            Text("大學階段", style: titleStyle),
            SizedBox(height: 10),
            Text(
              "目前我就讀於國立高雄科技大學資訊工程系。大學階段，我更明確確立了自己想朝向「影像辨識與人工智慧」領域發展的方向。"
                  "我學習 Python、C/C++、Java 等程式語言，並透過 OpenCV、TensorFlow 等工具實作影像處理與深度學習專案，"
                  "如深度學習與物聯網系統結合的應用開發。這些經驗讓我不僅理解模型訓練與資料處理的原理，"
                  "也體會到資料品質與模型設計對系統效能的影響。",
              style: bodyStyle,
            ),

            SizedBox(height: 25),

            // === 經驗與啟發 ===
            Text("經驗與啟發", style: titleStyle),
            SizedBox(height: 10),
            Text(
              "此外，我積極參與競賽與實務專案，例如全國程式設計競賽、Solve for Tomorrow 創新挑戰與資料科學相關比賽等，"
                  "並於大學擔任資訊工程系學會會長。這些經驗讓我學會團隊溝通、專案規劃與領導管理，"
                  "也讓我更清楚如何將技術與現實需求結合。",
              style: bodyStyle,
            ),

            SizedBox(height: 25),

            // === 未來展望 ===
            Text("未來展望", style: titleStyle),
            SizedBox(height: 10),
            Text(
              "未來我期望能往 Computer Vision、AI 模型開發與資料科學 的方向發展，"
                  "進一步研究影像資料的特徵抽取與模型優化。我相信程式不只是技術，更是一種改變世界的力量。"
                  "期望透過不斷的學習與實踐，成為能以技術創造價值、解決實際問題的工程師。",
              style: bodyStyle,
            ),
          ],
        ),
      ),
    );
  }
}

class Screen3 extends StatelessWidget {
  const Screen3({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: EdgeInsets.all(16),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text("大一時期", style: TextStyle(fontSize: 24,)),
            ],
          ),

          SizedBox(height: 10,),

          Row(
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              Container(
                height: 200,
                width: 140,
                //width: 200,
                child: ListView(
                  children: [
                    Text("1. 打工賺錢", style: TextStyle(fontSize: 20,)),
                    Text("2. 考取好成績", style: TextStyle(fontSize: 20,)),
                    Text("3. 學好程式", style: TextStyle(fontSize: 20,)),
                    Text("4. 人際關係", style: TextStyle(fontSize: 20,)),
                    Text("5. 拿取證照", style: TextStyle(fontSize: 20,)),
                    Text("6. 參與比賽", style: TextStyle(fontSize: 20,)),
                  ],
                ),
              ),
            ],
          ),

          Row(mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text("大二時期", style: TextStyle(fontSize: 24,)),
            ],),

          SizedBox(height: 10,),

          Row(
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              Container(
                height: 200,
                width: 140,
                //width: 200,
                child: ListView(
                  children: [
                    Text("1. 打工賺錢", style: TextStyle(fontSize: 20,)),
                    Text("2. 維持成績", style: TextStyle(fontSize: 20,)),
                    Text("3. 參與實習", style: TextStyle(fontSize: 20,)),
                    Text("4. 人際關係", style: TextStyle(fontSize: 20,)),
                    Text("5. 參與社團", style: TextStyle(fontSize: 20,)),
                    Text("6. side project", style: TextStyle(fontSize: 20,)),
                  ],
                ),
              ),
            ],
          ),

          Row(mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text("大三時期", style: TextStyle(fontSize: 24,)),
            ],),

          SizedBox(height: 10,),

          Row(
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              Container(
                height: 140,
                width: 140,
                //width: 200,
                child: ListView(
                  children: [
                    Text("1. 打工賺錢", style: TextStyle(fontSize: 20,)),
                    Text("2. 維持成績", style: TextStyle(fontSize: 20,)),
                    Text("3. 實作專題", style: TextStyle(fontSize: 20,)),
                    Text("4. 參與比賽", style: TextStyle(fontSize: 20,)),
                  ],
                ),
              ),
            ],
          ),

          Row(mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text("大四時期", style: TextStyle(fontSize: 24,)),
            ],),

          SizedBox(height: 10,),

          Row(
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              Container(
                height: 170,
                width: 140,
                //width: 200,
                child: ListView(
                  children: [
                    Text("1. 參與實習", style: TextStyle(fontSize: 20,)),
                    Text("2. 維持成績", style: TextStyle(fontSize: 20,)),
                    Text("3. 實作專題", style: TextStyle(fontSize: 20,)),
                    Text("4. 參與比賽", style: TextStyle(fontSize: 20,)),
                    Text("5. 推甄研究所", style: TextStyle(fontSize: 20,)),
                  ],
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
class Screen4 extends StatelessWidget {
  const Screen4({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text("未來專業方向", style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold)),
          SizedBox(height: 15),
          Text(
            "我對人工智慧領域特別是電腦視覺與資料科學充滿熱忱。過去透過深度學習課程與影像處理實作，"
                "我逐漸熟悉卷積神經網路（CNN）、Transformer等模型原理，並利用OpenCV進行影像辨識與特徵擷取實驗。"
                "未來希望能成為一位具備資料分析與模型設計能力的AI工程師，將影像辨識與資料預測應用於智慧工業或自動化系統中。",
            style: TextStyle(fontSize: 20),
          ),
          SizedBox(height: 25),
          Text("近期學習目標", style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
          SizedBox(height: 10),
          Text(
            "・強化TensorFlow與PyTorch模型開發能力\n"
                "・深入學習資料前處理與特徵工程技巧\n"
                "・了解MLOps與模型部署流程\n"
                "・結合IoT影像資料進行AIoT應用研究",
            style: TextStyle(fontSize: 20),
          ),
          SizedBox(height: 25),
          Text("長期發展方向", style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
          SizedBox(height: 10),
          Text(
            "期望能在未來成為Computer Vision或Machine Learning工程師，"
                "結合AI模型與資料分析，開發具智慧判斷與預測能力的系統，"
                "讓人工智慧技術能更貼近人們的日常生活與產業應用。",
            style: TextStyle(fontSize: 20),
          ),
        ],
      ),
    );
  }
}