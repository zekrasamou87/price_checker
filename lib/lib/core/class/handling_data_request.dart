import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';
import 'package:price_ckecker_app/lib/core/class/statusrequest.dart';
import 'package:price_ckecker_app/lib/core/constant/imageassets.dart';

class HandlingDataView extends StatelessWidget {
  final StatusRequest statusRequest;
  final Widget widget;
  const HandlingDataView({
    Key? key,
    required this.statusRequest,
    required this.widget,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return statusRequest == StatusRequest.loading
        ? Center(
          child: Lottie.asset(
            AppImageAsset.loadinglottie,
            width: 250,
            height: 250,
          ),
        )
        : statusRequest == StatusRequest.offlinefailure
        ? Center(
          child: Lottie.asset(
            AppImageAsset.offlinelottie,
            width: 250,
            height: 250,
          ),
        )
        : statusRequest == StatusRequest.serverfailure
        ? Center(
          child: Lottie.asset(
            AppImageAsset.serverlottie,
            width: 250,
            height: 250,
          ),
        )
        : statusRequest == StatusRequest.failure
        ? Center(
          child: Lottie.asset(
            AppImageAsset.noDatalottie,
            width: 250,
            height: 250,
            repeat: true,
          ),
        )
        : widget;
  }
}

class HandlingDataRequest extends StatelessWidget {
  final StatusRequest statusRequest;
  final Widget widget;
  const HandlingDataRequest({
    Key? key,
    required this.statusRequest,
    required this.widget,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return statusRequest == StatusRequest.loading
        ? Center(
          child: Lottie.asset(
            AppImageAsset.loadinglottie,
            width: 250,
            height: 250,
          ),
        )
        : statusRequest == StatusRequest.offlinefailure
        ? Center(
          child: Lottie.asset(
            AppImageAsset.serverlottie,
            width: 250,
            height: 250,
          ),
        )
        : statusRequest == StatusRequest.serverfailure
        ? Center(
          child: Lottie.asset(
            AppImageAsset.serverlottie,
            width: 250,
            height: 250,
          ),
        )
        : widget;
  }
}
