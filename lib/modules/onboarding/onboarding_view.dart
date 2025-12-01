import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../core/theme/app_theme.dart';
import '../../core/widgets/rounded_card.dart';
import '../../core/routes/app_routes.dart';

class OnboardingView extends StatefulWidget {
  const OnboardingView({Key? key}) : super(key: key);
  @override State<OnboardingView> createState() => _OnboardingViewState();
}

class _OnboardingViewState extends State<OnboardingView> {
  final PageController _pc = PageController();
  int index = 0;
  @override
  Widget build(BuildContext context) {
    final pages = [
      {"title":"Welcome to BillBuddy","sub":"Split bills without the headache","icon": Icons.sentiment_satisfied},
      {"title":"Add friends","sub":"Invite or add friends quickly","icon": Icons.group_add},
      {"title":"Split & settle","sub":"Multiple ways to split and confirm","icon": Icons.receipt_long},
    ];
    return Scaffold(
      backgroundColor: AppTheme.purple,
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: PageView.builder(
                controller: _pc,
                itemCount: pages.length,
                onPageChanged: (i)=>setState(()=>index=i),
                itemBuilder: (context,i){
                  final p = pages[i];
                  return Padding(
                    padding: const EdgeInsets.all(24.0),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        RoundedCard(
                          padding: const EdgeInsets.all(30),
                          child: Column(
                            children: [
                              Icon(p['icon'] as IconData, size: 80, color: AppTheme.purple),
                              const SizedBox(height:16),
                              Text(p['title'] as String, style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: AppTheme.purple)),
                              const SizedBox(height:10),
                              Text(p['sub'] as String, style: TextStyle(color: AppTheme.purple)),
                            ],
                          ),
                        ),
                      ],
                    ),
                  );
                },
              ),
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: List.generate(pages.length, (i)=>Container(
                margin: const EdgeInsets.symmetric(horizontal:6, vertical:18),
                width: index==i?22:10,
                height: 8,
                decoration: BoxDecoration(
                  color: index==i?AppTheme.peach:Colors.white24,
                  borderRadius: BorderRadius.circular(10),
                ),
              )),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal:24.0, vertical:12),
              child: Row(
                children: [
                  Expanded(child: OutlinedButton(
                    onPressed: ()=>Get.offAllNamed(Routes.LOGIN),
                    child: const Text("Skip", style: TextStyle(color: Colors.white)),
                    style: OutlinedButton.styleFrom(
                      side: BorderSide(color: Colors.white24),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
                      padding: const EdgeInsets.symmetric(vertical:14),
                    ),
                  )),
                  const SizedBox(width:12),
                  Expanded(child: ElevatedButton(
                    onPressed: (){
                      if(index < pages.length-1) _pc.nextPage(duration: const Duration(milliseconds:300), curve: Curves.easeInOut);
                      else Get.offAllNamed(Routes.LOGIN);
                    },
                    child: Text(index < pages.length-1 ? "Next" : "Get Started"),
                    style: ElevatedButton.styleFrom(backgroundColor: AppTheme.peach, foregroundColor: Colors.black, shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14))),
                  )),
                ],
              ),
            ),
            const SizedBox(height:10)
          ],
        ),
      ),
    );
  }
}
