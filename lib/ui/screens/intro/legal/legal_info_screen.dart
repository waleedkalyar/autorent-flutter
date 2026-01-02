import 'package:autorent/app/res/colors.dart';
import 'package:autorent/app/vm/app_view_model.dart';
import 'package:autorent/ui/components/app_web_view.dart';
import 'package:autorent/ui/components/loading_view.dart';
import 'package:autorent/ui/components/no_data_view.dart';
import 'package:autorent/ui/utils/common.dart';
import 'package:autorent/ui/utils/extensions.dart';
import 'package:domain/lib.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:flutter_html/flutter_html.dart';

class LegalInfoScreen extends StatelessWidget {
  static const String route = "legal-info";

  const LegalInfoScreen({super.key});

  @override
  Widget build(BuildContext context) {
    var arguments =
        ModalRoute.of(context)?.settings.arguments as Map<String, Object?>;
    String slug = arguments["slug"]?.toString() ?? "";
    String? webUrl = arguments["url"] as String?  ?? "";

    //print("URL -> $webUrl");

// Proper null and empty check
    bool webViewMode = true;
    String loadUrl = (webUrl.trim().isEmpty || webUrl.toLowerCase() == "null")
        ? "https://autorent-web.vercel.app/$slug"
        : webUrl;

   // print("LOAD URL -> $loadUrl");
    return Scaffold(
      backgroundColor: appWhite,
      body: SafeArea(
        child: webViewMode
            ? Column(
                mainAxisSize: MainAxisSize.max,
                children: [
                  Container(
                    padding:
                        const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
                    decoration: const BoxDecoration(color: appWhite),
                    child: Row(
                      mainAxisSize: MainAxisSize.max,
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        InkWell(
                            customBorder: const CircleBorder(),
                            onTap: () {
                              Navigator.of(context).pop();
                            },
                            child: const Padding(
                              padding: EdgeInsets.all(6.0),
                              child: Icon(
                                Icons.arrow_back_ios_new,
                                size: 22,
                                color: appBlack,
                              ),
                            )),
                        //12.width,
                        Flexible(
                          child: Text(
                            slug.replaceAll("-", " ").toTitleCase,
                            overflow: TextOverflow.ellipsis,
                            textAlign: TextAlign.center,
                            maxLines: 3,
                            style: Theme.of(context)
                                .textTheme
                                .headlineSmall
                                ?.copyWith(
                                    color: appBlack,
                                    fontWeight: FontWeight.w700,
                                    fontSize: 18),
                          ),
                        ),
                        InkWell(
                          customBorder: const CircleBorder(),
                          onTap: () {},
                          child: const Padding(
                            padding: EdgeInsets.all(6.0),
                            child: Icon(
                              Icons.more_vert,
                              size: 24,
                              color: appTransparent,
                            ),
                          ),
                        )
                      ],
                    ),
                  ),
                  6.height,
                  Expanded(
                      child: AppWebView(
                          url: loadUrl))
                ],
              )
            : Consumer<AppViewModel>(
                builder: (_, viewModel, __) {
                  return FutureBuilder(
                      future: viewModel.getLegalInfoBySlug(slug),
                      builder: (ctx, snapshots) {
                        if (snapshots.connectionState ==
                            ConnectionState.waiting) {
                          return Column(
                            children: [
                              Container(
                                padding: const EdgeInsets.symmetric(
                                    horizontal: 10, vertical: 8),
                                decoration:
                                    const BoxDecoration(color: appWhite),
                                child: Row(
                                  mainAxisSize: MainAxisSize.max,
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    InkWell(
                                        customBorder: const CircleBorder(),
                                        onTap: () {
                                          Navigator.of(context).pop();
                                        },
                                        child: const Padding(
                                          padding: EdgeInsets.all(6.0),
                                          child: Icon(
                                            Icons.arrow_back_ios_new,
                                            size: 22,
                                            color: appBlack,
                                          ),
                                        )),
                                    Column(
                                      mainAxisAlignment:
                                          MainAxisAlignment.center,
                                      crossAxisAlignment:
                                          CrossAxisAlignment.center,
                                      children: [
                                        Text(
                                          "",
                                          style: Theme.of(context)
                                              .textTheme
                                              .headlineSmall
                                              ?.copyWith(
                                                  color: appBlack,
                                                  fontWeight: FontWeight.w700,
                                                  fontSize: 20),
                                        ),
                                      ],
                                    ),
                                    InkWell(
                                      customBorder: const CircleBorder(),
                                      onTap: () {},
                                      child: const Padding(
                                        padding: EdgeInsets.all(6.0),
                                        child: Icon(
                                          Icons.more_vert,
                                          size: 24,
                                          color: appTransparent,
                                        ),
                                      ),
                                    )
                                  ],
                                ),
                              ),
                              const Expanded(
                                  child: Center(
                                child: LoadingView(),
                              )),
                            ],
                          );
                        } else {
                          if (snapshots.hasData) {
                            LegalInfoModel info =
                                snapshots.data as LegalInfoModel;
                            return Column(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Container(
                                  padding: const EdgeInsets.symmetric(
                                      horizontal: 10, vertical: 8),
                                  decoration:
                                      const BoxDecoration(color: appWhite),
                                  child: Row(
                                    mainAxisSize: MainAxisSize.max,
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,
                                    children: [
                                      InkWell(
                                          customBorder: const CircleBorder(),
                                          onTap: () {
                                            Navigator.of(context).pop();
                                          },
                                          child: const Padding(
                                            padding: EdgeInsets.all(6.0),
                                            child: Icon(
                                              Icons.arrow_back_ios_new,
                                              size: 22,
                                              color: appBlack,
                                            ),
                                          )),
                                      //12.width,
                                      Flexible(
                                        child: Text(
                                          info.title.toString(),
                                          overflow: TextOverflow.ellipsis,
                                          textAlign: TextAlign.center,
                                          maxLines: 3,
                                          style: Theme.of(context)
                                              .textTheme
                                              .headlineSmall
                                              ?.copyWith(
                                                  color: appBlack,
                                                  fontWeight: FontWeight.w700,
                                                  fontSize: 18),
                                        ),
                                      ),
                                      InkWell(
                                        customBorder: const CircleBorder(),
                                        onTap: () {},
                                        child: const Padding(
                                          padding: EdgeInsets.all(6.0),
                                          child: Icon(
                                            Icons.more_vert,
                                            size: 24,
                                            color: appTransparent,
                                          ),
                                        ),
                                      )
                                    ],
                                  ),
                                ),
                                6.height,
                                Flexible(
                                  fit: FlexFit.loose,
                                  child: SingleChildScrollView(
                                    child: Padding(
                                      padding: const EdgeInsets.symmetric(
                                          horizontal: 12.0, vertical: 0),
                                      child: Html(
                                        data: info.content,
                                      ),
                                    ),
                                  ),
                                ),
                              ],
                            );
                          } else {
                            return Column(
                              children: [
                                Container(
                                  padding: const EdgeInsets.symmetric(
                                      horizontal: 10, vertical: 8),
                                  decoration:
                                      const BoxDecoration(color: appWhite),
                                  child: Row(
                                    mainAxisSize: MainAxisSize.max,
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,
                                    children: [
                                      InkWell(
                                          customBorder: const CircleBorder(),
                                          onTap: () {
                                            Navigator.of(context).pop();
                                          },
                                          child: const Padding(
                                            padding: EdgeInsets.all(6.0),
                                            child: Icon(
                                              Icons.arrow_back_ios_new,
                                              size: 22,
                                              color: appBlack,
                                            ),
                                          )),
                                      Column(
                                        mainAxisAlignment:
                                            MainAxisAlignment.center,
                                        crossAxisAlignment:
                                            CrossAxisAlignment.center,
                                        children: [
                                          Text(
                                            "",
                                            style: Theme.of(context)
                                                .textTheme
                                                .headlineSmall
                                                ?.copyWith(
                                                    color: appBlack,
                                                    fontWeight: FontWeight.w700,
                                                    fontSize: 20),
                                          ),
                                        ],
                                      ),
                                      InkWell(
                                        customBorder: const CircleBorder(),
                                        onTap: () {},
                                        child: const Padding(
                                          padding: EdgeInsets.all(6.0),
                                          child: Icon(
                                            Icons.more_vert,
                                            size: 24,
                                            color: appTransparent,
                                          ),
                                        ),
                                      )
                                    ],
                                  ),
                                ),
                                const Expanded(
                                    child: Center(
                                  child: NoDataView(),
                                )),
                              ],
                            );
                          }
                        }
                      });
                },
              ),
      ),
    );
  }
}
