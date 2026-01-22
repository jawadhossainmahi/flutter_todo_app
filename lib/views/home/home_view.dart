import 'dart:math';

import 'package:flutter/material.dart';
import 'package:todo_list_app/extensions/space_exs.dart';
import 'package:todo_list_app/utils/app_colors.dart';
import 'package:todo_list_app/utils/app_str.dart';
import 'package:todo_list_app/utils/constants.dart';
import 'package:todo_list_app/views/home/widget/fab.dart';
import 'package:todo_list_app/views/home/widget/task.dart';
import 'package:lottie/lottie.dart';
import 'package:animate_do/animate_do.dart';

class HomeView extends StatefulWidget {
  const HomeView({super.key});

  @override
  State<HomeView> createState() => _HomeViewState();
}

class _HomeViewState extends State<HomeView> {
  // final List<int> testing = [1, 2, 3, 5, 5, 5, 5, 5, 5];
  final List<int> testing = [];
  @override
  Widget build(BuildContext context) {
    TextTheme textTheme = Theme.of(context).textTheme;
    return Scaffold(
      backgroundColor: Colors.white,
      floatingActionButton: Fab(),
      body: HomeBody(textTheme: textTheme, testing: testing),
    );
  }
}

class HomeBody extends StatelessWidget {
  const HomeBody({super.key, required this.textTheme, required this.testing});

  final TextTheme textTheme;
  final List<int> testing;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: double.infinity,
      width: double.infinity,
      child: Column(
        children: [
          /// Custom App bar
          Container(
            margin: EdgeInsets.only(top: 30),
            width: double.infinity,
            height: 100,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                // progress indicator
                SizedBox(
                  width: 25,
                  height: 25,
                  child: CircularProgressIndicator(
                    value: 1 / 3,
                    backgroundColor: Colors.grey,
                    valueColor: AlwaysStoppedAnimation(AppColors.primaryColor),
                  ),
                ),

                /// space
                25.w,

                /// Top Level Task info
                Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(AppStr.mainTitle, style: textTheme.displayLarge),
                    3.h,
                    Text("1 of 3 Task", style: textTheme.titleMedium),
                  ],
                ),
              ],
            ),
          ),

          /// Divider
          Padding(
            padding: const EdgeInsets.only(top: 10),
            child: Divider(thickness: 2, indent: 100),
          ),

          /// Tasks
          /// Tasks
          Expanded(
            child: testing.isNotEmpty
                ? ListView.builder(
                    itemCount: testing.length,
                    scrollDirection: Axis.vertical,
                    itemBuilder: (context, index) {
                      return Dismissible(
                        key: Key(index.toString()),
                        direction: DismissDirection.horizontal,
                        onDismissed: (_) {
                          // we will remove current task from db
                        },
                        background: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(Icons.delete_outline, color: Colors.grey),
                            Text(
                              AppStr.deletedTask,
                              style: TextStyle(color: Colors.grey),
                            ),
                          ],
                        ),
                        child: Task(),
                      );
                    },
                  )
                : Center(
                    child: Column(
                      mainAxisSize:
                          MainAxisSize.min, // <-- make column height minimal
                      mainAxisAlignment: MainAxisAlignment
                          .center, // <-- center children vertically
                      children: [
                        FadeIn(
                          child: SizedBox(
                            width: 200,
                            height: 200,
                            child: Lottie.asset(lottieURl, animate: true),
                          ),
                        ),
                        16.h, // optional spacing
                        FadeInUp(
                          from: 30,
                          child: Text(
                            AppStr.doneAllTask,
                            textAlign: TextAlign.center,
                            style: TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
          ),
        ],
      ),
    );
  }
}
