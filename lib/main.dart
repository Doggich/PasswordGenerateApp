import 'package:app1/src/utils/generatePassWord.dart';
import 'package:flutter/material.dart';
import 'src/utils/clipBoard.dart';
import 'src/utils/generatePassWord.dart' as pas;

void main() {
  runApp(MyApp());
}

class MyApp extends StatefulWidget {
  @override
  _MyAppState createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  TextEditingController _textEditingController = TextEditingController();
  bool IsDark = true;
  double FontSize = 18;
  int passwordLength = 8;
  bool upperCase = true;
  bool lowerCase = true;
  bool numericCase = true;
  bool specialSymbolsCase = false;

  void generatePassword(BuildContext context) {
    if (_textEditingController.text.isNotEmpty) {
      _textEditingController.text = "";
    }

    if (upperCase == false &&
        lowerCase == false &&
        numericCase == false &&
        specialSymbolsCase == false) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            "Please select at least one option type!",
            style: TextStyle(
              color: Colors.white70,
              fontFamily: "Consolas",
              fontSize: 14,
            ),
          ),
          backgroundColor: IsDark ? Colors.red.shade500 : Colors.red.shade400,

          duration: Duration(seconds: 2),
        ),
      );
      return;
    }

    String temp = pas.genPas(
      passwordLength,
      lowerCase,
      upperCase,
      numericCase,
      specialSymbolsCase,
    );

    setState(() {
      _textEditingController.text = temp;
    });
  }

  @override
  void dispose() {
    _textEditingController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: "Generate password APP",
      debugShowCheckedModeBanner: false,
      theme:
          IsDark
              ? ThemeData.dark().copyWith(
                colorScheme: ColorScheme.dark(
                  primary: Colors.indigo.shade600,
                  secondary: Colors.deepOrange,
                  surface: Colors.indigo.shade600,
                ),
              )
              : ThemeData.light().copyWith(
                colorScheme: ColorScheme.light(
                  primary: Colors.indigo.shade400,
                  secondary: Colors.deepOrangeAccent,
                  surface: Colors.indigo.shade400,
                ),
              ),
      home: Scaffold(
        appBar: AppBar(
          title: Text(
            "Generate Password",
            style: TextStyle(
              fontFamily: "Consolas",
              fontSize: FontSize,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
        body: Builder(
          builder: (context) {
            return Column(
              children: [
                Container(
                  height: 100,
                  padding: EdgeInsets.all(12),
                  child: TextField(
                    controller: _textEditingController,
                    decoration: InputDecoration(
                      border: OutlineInputBorder(),
                      labelText: "Your Password",
                      labelStyle: TextStyle(
                        fontFamily: "Consolas",
                        fontSize: 14,
                        fontWeight: FontWeight.bold,
                        color:
                            IsDark
                                ? Colors.indigoAccent.shade400
                                : Colors.blueGrey.shade400,
                      ),
                    ),
                    readOnly: true,
                  ),
                ),
                Expanded(
                  child: SingleChildScrollView(
                    child: Column(
                      children: [
                        CheckboxListTile(
                          value: upperCase,
                          onChanged: (bool? value) {
                            setState(() {
                              upperCase = value ?? false;
                            });
                          },
                          title: Text(
                            "Upper case",
                            style: TextStyle(
                              fontFamily: "Consolas",
                              fontSize: 16,
                            ),
                          ),
                          subtitle: Text(
                            "[A-Z]",
                            style: TextStyle(
                              fontFamily: "Consolas",
                              fontSize: 12,
                            ),
                          ),
                          secondary: const Icon(Icons.text_format_outlined),
                        ),
                        CheckboxListTile(
                          value: lowerCase,
                          onChanged: (bool? value) {
                            setState(() {
                              lowerCase = value ?? false;
                            });
                          },
                          title: Text(
                            "Lower case",
                            style: TextStyle(
                              fontFamily: "Consolas",
                              fontSize: 16,
                            ),
                          ),
                          subtitle: Text(
                            "[a-z]",
                            style: TextStyle(
                              fontFamily: "Consolas",
                              fontSize: 12,
                            ),
                          ),
                          secondary: const Icon(Icons.text_fields),
                        ),
                        CheckboxListTile(
                          value: numericCase,
                          onChanged: (bool? value) {
                            setState(() {
                              numericCase = value ?? false;
                            });
                          },
                          title: Text(
                            "Numbers",
                            style: TextStyle(
                              fontFamily: "Consolas",
                              fontSize: 16,
                            ),
                          ),
                          subtitle: Text(
                            "[0-9]",
                            style: TextStyle(
                              fontFamily: "Consolas",
                              fontSize: 12,
                            ),
                          ),
                          secondary: const Icon(Icons.numbers),
                        ),
                        CheckboxListTile(
                          value: specialSymbolsCase,
                          onChanged: (bool? value) {
                            setState(() {
                              specialSymbolsCase = value ?? false;
                            });
                          },
                          title: Text(
                            "Special Symbols",
                            style: TextStyle(
                              fontFamily: "Consolas",
                              fontSize: 16,
                            ),
                          ),
                          subtitle: Text(
                            "[!@#\$...]",
                            style: TextStyle(
                              fontFamily: "Consolas",
                              fontSize: 12,
                            ),
                          ),
                          secondary: const Icon(Icons.priority_high),
                        ),
                      ],
                    ),
                  ),
                ),
                Container(
                  padding: EdgeInsets.symmetric(horizontal: 20),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        "Length: $passwordLength",
                        style: TextStyle(
                          fontFamily: "Consolas",
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      Expanded(
                        child: Slider(
                          value: passwordLength.toDouble(),
                          min: 8,
                          max: 24,
                          divisions: 16,
                          label: passwordLength.toString(),
                          onChanged: (double value) {
                            setState(() {
                              passwordLength = value.round();
                            });
                          },
                        ),
                      ),
                    ],
                  ),
                ),
                Container(
                  padding: EdgeInsets.all(16),
                  child: Column(
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Container(
                            margin: EdgeInsets.only(right: 8),
                            child: SizedBox(
                              width: 120,
                              height: 50,
                              child: FloatingActionButton(
                                onPressed:
                                    () => {
                                      if (_textEditingController
                                          .text
                                          .isNotEmpty)
                                        {
                                          copyToClipboard(
                                            _textEditingController.text,
                                          ),
                                          ScaffoldMessenger.of(
                                            context,
                                          ).showSnackBar(
                                            SnackBar(
                                              content: Text(
                                                "Password copied!",
                                                style: TextStyle(
                                                  color: Colors.white70,
                                                  fontFamily: "Consolas",
                                                  fontSize: 14,
                                                ),
                                              ),
                                              backgroundColor:
                                                  IsDark
                                                      ? Colors.green.shade600
                                                      : Colors.green.shade400,
                                              duration: Duration(seconds: 1),
                                            ),
                                          ),
                                        },
                                    },
                                child: Row(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    Icon(Icons.copy),
                                    SizedBox(width: 4),
                                    Text(
                                      "Copy",
                                      style: TextStyle(
                                        fontFamily: "Consolas",
                                        fontSize: 16,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ),
                          SizedBox(
                            width: 120,
                            height: 50,
                            child: FloatingActionButton(
                              onPressed:
                                  () => {
                                    setState(() {
                                      IsDark = !IsDark;
                                    }),
                                  },
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Icon(
                                    IsDark
                                        ? Icons.light_mode_outlined
                                        : Icons.dark_mode_outlined,
                                  ),
                                  SizedBox(width: 4),
                                  Text(
                                    IsDark ? "Light" : "Dark",
                                    style: TextStyle(
                                      fontFamily: "Consolas",
                                      fontSize: 16,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ],
                      ),
                      SizedBox(height: 16),
                      Container(
                        width: 265,
                        height: 80,
                        child: FloatingActionButton(
                          onPressed: () => generatePassword(context),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Icon(Icons.autorenew_rounded),
                              SizedBox(width: 8),
                              Text(
                                "Generate",
                                style: TextStyle(
                                  fontFamily: "Consolas",
                                  fontSize: 18,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}
