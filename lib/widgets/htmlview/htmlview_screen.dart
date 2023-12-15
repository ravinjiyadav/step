// // ignore_for_file: prefer_const_constructors

// import 'package:flutter/material.dart';
// import 'package:get/get.dart';
// import 'package:step_app/utilities/text_size_utility.dart';
// import 'package:step_app/widgets/appbars/common_appbar.dart';
// import 'package:flutter_widget_from_html/flutter_widget_from_html.dart';
// import 'package:step_app/widgets/htmlview/htmlview_controller.dart';

// class HtmlViewScreen extends StatelessWidget {
//   HtmlViewScreen({Key? key}) : super(key: key);

//   final HtmlViewController controller = Get.find();

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: appbarOnlyTitleCenter("Privacy Policy",
//           centerTitle: false, isBackBtnShow: true),
//       body: Padding(
//           padding: EdgeInsets.all(TextSizeUtility.scafoldPadding),
//           child: Obx(
//             () => controller.htmlView.value == ""
//                 ? Container()
//                 : HtmlWidget(
//                     // the first parameter (`html`) is required
//                     '''
//           ${controller.htmlView.value}
//           ''',
//                     //   '''
//                     // <h3>Heading</h3>
//                     // <p>
//                     //   A paragraph with <strong>strong</strong>, <em>emphasized</em>
//                     //   and <span style="color: red">colored</span> text.
//                     // </p>
//                     // ''',

//                     // all other parameters are optional, a few notable params:

//                     // specify custom styling for an element
//                     // see supported inline styling below
//                     // customStylesBuilder: (element) {
//                     //   if (element.classes.contains('foo')) {
//                     //     return {'color': 'red'};
//                     //   }

//                     //   return null;
//                     // },

//                     // customWidgetBuilder: (element) {
//                     //   if (element.attributes['foo'] == 'bar') {
//                     //     // render a custom block widget that takes the full width
//                     //     return FooBarWidget();
//                     //   }

//                     //   if (element.attributes['fizz'] == 'buzz') {
//                     //     // render a custom widget inline with surrounding text
//                     //     return InlineCustomWidget(
//                     //       child: FizzBuzzWidget(),
//                     //     )
//                     //   }

//                     //   return null;
//                     // },

//                     // this callback will be triggered when user taps a link
//                     // onTapUrl: (url) => printDebugCustom('tapped $url'),

//                     // select the render mode for HTML body
//                     // by default, a simple `Column` is rendered
//                     // consider using `ListView` or `SliverList` for better performance
//                     renderMode: RenderMode.column,

//                     // set the default styling for text
//                     // textStyle: TextStyle(fontSize: 14),
//                   ),
//           )),
//     );
//   }
// }
