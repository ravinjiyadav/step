import 'package:flutter/material.dart';
import 'package:flutter_html/flutter_html.dart';
import 'package:step_app/utilities/const_funtions.dart';

class CustomHtmlWidget extends StatefulWidget {
  final String data;

  const CustomHtmlWidget({super.key, required this.data});

  @override
  State<CustomHtmlWidget> createState() => _CustomHtmlWidgetState();
}

class _CustomHtmlWidgetState extends State<CustomHtmlWidget> {
  @override
  Widget build(BuildContext context) {
    return Html(
        data: """
        ${widget.data}
                      """,
        onLinkTap: (
          url,
          attributes,
          element,
        ) {
          if (url != null) {
            launchUrlBrowser(url);
          }
        });
  }
}

//
// import 'package:flutter/material.dart';
// import 'package:flutter_html/flutter_html.dart';
// import 'package:url_launcher/url_launcher.dart';
//
// class CustomHtmlWidget extends StatefulWidget {
//   final String data;
//
//   const CustomHtmlWidget({super.key, required this.data});
//
//   @override
//   State<CustomHtmlWidget> createState() => _CustomHtmlWidgetState();
// }
//
// class _CustomHtmlWidgetState extends State<CustomHtmlWidget> {
//   @override
//   Widget build(BuildContext context) {
//     return SingleChildScrollView(
//       child: Html(
//         data: widget.data,
//         style: {
//           "div": Style(
//             padding: HtmlPaddings.zero,
//           ),
//           "h4": Style(
//             color: Colors.white,
//             fontSize: FontSize.large,
//             fontWeight: FontWeight.bold,
//           ),
//           "ul": Style(
//             padding: HtmlPaddings.zero,
//             margin: Margins.zero,
//           ),
//           "li": Style(
//             color: Colors.white,
//             fontSize: FontSize.medium,
//           ),
//           "span": Style(
//             color: Colors.white,
//           ),
//         },
//         onLinkTap: (url, attributes, element) {
//           if (url != null) {
//             launchUrl(Uri.parse(url));
//           }
//         },
//       ),
//     );
//   }
// }



