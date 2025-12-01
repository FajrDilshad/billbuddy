import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../core/theme/app_theme.dart';
import '../../core/widgets/avatar_widget.dart';
import '../../core/widgets/rounded_card.dart';


class SplitView extends StatefulWidget {
  const SplitView({Key? key}) : super(key: key);
  @override State<SplitView> createState() => _SplitViewState();
}

class _SplitViewState extends State<SplitView> {
  double me = 200.86;
  double tony = 450;
  double kiya = 600;
  @override Widget build(BuildContext context) {
    final total = me + tony + kiya;
    return Scaffold(
      backgroundColor: AppTheme.purple,
      appBar: AppBar(backgroundColor: AppTheme.purple, elevation: 0, title: const Text("Split Now")),
      body: SafeArea(child: Padding(
        padding: const EdgeInsets.all(18),
        child: Column(
          children: [
            RoundedCard(child: Column(
              children: [
                Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
                  const Text("Team Dinner", style: TextStyle(fontWeight: FontWeight.bold, color: Color(0xFF322A5F))),
                  Text("₹ ${total.toStringAsFixed(2)}", style: const TextStyle(fontWeight: FontWeight.bold, color: Color(0xFF322A5F))),
                ]),
                const SizedBox(height:8),
                Row(children: const [
                  AvatarCircle(name: "Me"),
                  SizedBox(width:8),
                  AvatarCircle(name: "Tony"),
                  SizedBox(width:8),
                  AvatarCircle(name: "Kiya"),
                ]),
              ],
            )),
            const SizedBox(height:18),
            _personRow("Me", me, (v)=>setState(()=>me=v)),
            const SizedBox(height:8),
            _personRow("Tony", tony, (v)=>setState(()=>tony=v)),
            const SizedBox(height:8),
            _personRow("Kiyara", kiya, (v)=>setState(()=>kiya=v)),
            const Spacer(),
            ElevatedButton(onPressed: (){
              Get.snackbar("Confirmed", "Split successful", backgroundColor: AppTheme.peach, colorText: Colors.black);
              Get.back();
            }, child: const Padding(
              padding: EdgeInsets.symmetric(vertical:14.0, horizontal:40),
              child: Text("Confirm Split"),
            )),
          ],
        ),
      )),
    );
  }

  Widget _personRow(String name, double value, Function(double) onChanged) {
    return Column(
      children: [
        Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
          Text(name),
          Text(value.toStringAsFixed(2)),
        ]),
        Slider(value: value, min: 0, max: 1000, onChanged: onChanged),
      ],
    );
  }
}
