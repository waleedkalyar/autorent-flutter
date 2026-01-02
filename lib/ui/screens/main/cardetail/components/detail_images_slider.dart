import 'package:autorent/app/res/colors.dart';
import 'package:autorent/ui/components/app_network_image.dart';
import 'package:autorent/ui/utils/extensions.dart';
import 'package:data/lib.dart';
import 'package:domain/lib.dart';
import 'package:flutter/material.dart';

class DetailImagesSlider extends StatefulWidget {
  final List<DetailMedia> media;
  final String? heroTag;

  const DetailImagesSlider({super.key, required this.media, this.heroTag});

  @override
  State<DetailImagesSlider> createState() => _DetailImagesSliderState();
}

class _DetailImagesSliderState extends State<DetailImagesSlider> {
  final PageController _controller =
      PageController(initialPage: 0, viewportFraction: 1, keepPage: true);

  late int _currentPage;

  @override
  void initState() {
    _currentPage = 0;
    DetailMedia media = widget.media
        .firstWhere((m) => m.featured?.toUpperCase().toString() == "Y");
    widget.media
        .removeWhere((m) => m.featured?.toUpperCase().toString() == "Y");
    widget.media.insert(0, media);
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    bool isTablet = MediaQuery.of(context).size.shortestSide > 600;
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.center,
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        SizedBox(
          height: isTablet ? 460 : 230,
          child: PageView(
            pageSnapping: true,
            controller: _controller,
            onPageChanged: (page) {
              setState(() {
                _currentPage = page;
              });
            },
            children: widget.media.map((media) {
              return ClipRRect(
                borderRadius: BorderRadius.circular(1),
                child: Hero(
                  tag: widget.heroTag ?? "",
                  child: AppNetworkImage.network(
                    "$baseUrlWithProtocol${media.path}",
                    height: isTablet? 400: 200,
                    width: double.infinity,
                    fit: BoxFit.cover,
                  ),
                ),
              );
            }).toList(),
          ),
        ),
        12.height,
        SizedBox(
          height: 30,
          width: double.infinity,
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 12.0),
            child: ListView.builder(
              itemBuilder: (ctx, index) {
                return Container(
                  width: 40,
                  height: 20,
                  padding: const EdgeInsets.symmetric(horizontal: 2, vertical: 2),
                  margin: const EdgeInsets.symmetric(horizontal: 6),
                  decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(4),
                      color: appSlate,
                      border: Border.all(
                          color: _currentPage == index ? appBlue : appSlateBlue,
                          width: _currentPage == index ? 1.5 : 0.5)),
                  child: InkWell(
                    onTap: () =>
                        (_currentPage + 1 == index || _currentPage - 1 == index)
                            ? _controller.animateToPage(index,
                                duration: const Duration(milliseconds: 300),
                                curve: Curves.linear)
                            : _controller.jumpToPage(index),
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(4),
                      child: AppNetworkImage.network(
                        "$baseUrlWithProtocol${widget.media[index].path}",
                        width: 40,
                        height: 20,
                        fit: BoxFit.cover,
                      ),
                    ),
                  ),
                );
              },
              itemCount: widget.media.length,
              shrinkWrap: true,
              physics: const ClampingScrollPhysics(),
              scrollDirection: Axis.horizontal,
            ),
          ),
        ),
      ],
    );
  }
}
