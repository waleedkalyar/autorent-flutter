import 'package:autorent/app/res/colors.dart';
import 'package:autorent/generated/assets.dart';
import 'package:autorent/ui/components/app_network_image.dart';
import 'package:autorent/ui/utils/common.dart';
import 'package:autorent/ui/utils/extensions.dart';
import 'package:data/lib.dart';
import 'package:domain/lib.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class ItemNotification extends StatelessWidget {
  final NotificationModel notification;

  const ItemNotification({super.key, required this.notification});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        InkWell(
          customBorder:
              RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
          onTap: () {},
          child: Container(
            margin: const EdgeInsets.symmetric(vertical: 8),
            child: Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      border: Border.all(color: appGrayLight, width: 1)),
                  child: notification.media != null
                      ? isSvg(notification.media!.path.toString())
                          ? SvgPicture.network(
                              "$baseUrlWithProtocol/${notification.media?.path}",
                              width: 26,
                              height: 26,
                              colorFilter: const ColorFilter.mode(
                                  appBlack, BlendMode.srcIn),
                              errorBuilder: (_, __, ___) {
                                return SvgPicture.asset(
                                  Assets.iconsNotFound,
                                  width: 26,
                                  height: 26,
                                  colorFilter: const ColorFilter.mode(
                                      appBlack, BlendMode.srcIn),
                                );
                              },
                            )
                          : AppNetworkImage.network(
                              "$baseUrlWithProtocol/${notification.media?.path}",
                              width: 26,
                              height: 26,
                              shimmerShape: BoxShape.circle)
                      : SvgPicture.asset(
                          Assets.iconsNotificationsOutlined,
                          width: 26,
                          height: 26,
                          colorFilter:
                              const ColorFilter.mode(appBlack, BlendMode.srcIn),
                        ),
                ),
                8.width,
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        "${notification.title}",
                        style: Theme.of(context).textTheme.labelLarge?.copyWith(
                            color: appBlack, fontWeight: FontWeight.w600),
                      ),
                      notification.content != null &&
                              notification.content!.isNotEmpty
                          ? Text(
                              "${notification.content}",
                              style: Theme.of(context)
                                  .textTheme
                                  .bodyMedium
                                  ?.copyWith(color: appGrayDark, fontSize: 12),
                              maxLines: 2,
                              overflow: TextOverflow.ellipsis,
                            )
                          : 0.height,
                      Text(
                        "${notification.createdAt.to12HoursTime()}",
                        style: Theme.of(context)
                            .textTheme
                            .bodySmall
                            ?.copyWith(color: appGray),
                      )
                    ],
                  ),
                ),
                10.width,
                Row(
                  children: [
                    notification.pin == "Y"
                        ? const Icon(
                            Icons.circle,
                            size: 10,
                            color: appBlue,
                          )
                        : 0.width,
                    5.width,
                    // SvgPicture.asset(
                    //   Assets.iconsArrowRight,
                    //   width: 18,
                    //   height: 18,
                    //   colorFilter:
                    //       const ColorFilter.mode(appGrayDark, BlendMode.srcIn),
                    // ),
                  ],
                )
              ],
            ),
          ),
        ),
      ],
    );
  }

  bool isSvg(String path) {
    debugPrint(
      "IS SVG -> path: $path result -> ${path.toLowerCase().endsWith('.svg')}",
    );
    debugPrint(
      "$baseUrlWithProtocol/${notification.media?.path}",
    );
    return path.toLowerCase().endsWith('.svg');
  }
}
