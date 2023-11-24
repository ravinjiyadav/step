import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:step_app/screens/nft_package_detail/nft_package_detail_widget.dart';
import 'package:step_app/utilities/const_funtions.dart';
import 'package:step_app/widgets/appbars/common_appbar.dart';

class NFTDetailScreen extends StatelessWidget {
  const NFTDetailScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: appbarOnlyTitleCenter("NFT Details",
          centerTitle: false, isBackBtnShow: true),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: EdgeInsets.all(8.w),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                sizedboxheight(10),
                nftDetailData(),
                sizedboxheight(10),
                recentPurchase()
              ],
            ),
          ),
        ),
      ),
    );
  }
}
