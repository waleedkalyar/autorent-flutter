import 'package:autorent/app/res/colors.dart';
import 'package:autorent/app/vm/app_view_model.dart';
import 'package:autorent/ui/utils/extensions.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:shimmer/shimmer.dart' show Shimmer;

class AppFormsHeader extends StatelessWidget {
  final String pageSlug;

  const AppFormsHeader({super.key, required this.pageSlug});

  @override
  Widget build(BuildContext context) {
    return FutureBuilder(
        future: context.read<AppViewModel>().getPageDetailsBySlug(pageSlug),
        builder: (ctx, snapshots) {
          if (snapshots.connectionState == ConnectionState.waiting) {
            return const AppFormHeadersShimmer();
          } else {
            if (snapshots.hasData) {
              return Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    "${snapshots.data?.title}",
                    style: Theme.of(context)
                        .textTheme
                        .headlineMedium
                        ?.copyWith(fontWeight: FontWeight.w600, fontSize: 18),
                  ),
                  snapshots.data?.subtitle != null ? 5.height : 0.height,
                  snapshots.data?.subtitle != null
                      ? Text(
                          "${snapshots.data?.subtitle}",
                          style: Theme.of(context)
                              .textTheme
                              .labelMedium
                              ?.copyWith(color: appGray),
                        )
                      : 0.height,
                  20.height,
                ],
              );
            } else {
              return 0.height;
            }
          }
        });
  }
}

class AppFormHeadersShimmer extends StatelessWidget {
  const AppFormHeadersShimmer({super.key});

  @override
  Widget build(BuildContext context) {
    return Shimmer.fromColors(
      baseColor: Colors.grey[300]!,
      highlightColor: Colors.grey[100]!,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            height: 20,
            width: 200,
            color: Colors.white,
          ),
          const SizedBox(height: 5),
          Container(
            height: 14,
            width: double.infinity,
            color: Colors.white,
          ),
          const SizedBox(height: 20),
        ],
      ),
    );
  }
}
