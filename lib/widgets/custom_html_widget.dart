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
