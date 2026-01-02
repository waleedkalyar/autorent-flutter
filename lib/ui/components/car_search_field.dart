import 'package:autorent/app/res/colors.dart';
import 'package:autorent/ui/components/app_network_image.dart';
import 'package:autorent/ui/components/autocomplete_textfield.dart';
import 'package:autorent/ui/screens/main/carlist/vm/cars_list_view_model.dart';
import 'package:autorent/ui/utils/extensions.dart';
import 'package:data/lib.dart';
import 'package:domain/lib.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:provider/provider.dart';

class CarSearchField extends StatefulWidget {
  final bool readOnly;
  final String hintText;
  final String? prefixIcon;
  final String? postfixIcon;
  final TextInputType? inputType;
  final int? minLines;
  final int? maxLines;
  final TextInputAction? inputAction;
  final String? error;
  final String? initialValue;
  final InputDecoration? decoration;
  final TextEditingController? controller;

  //final List<CarResponse>? cars;

  final Function(CarResponse car)? onItemSelect;

  const CarSearchField(
      {super.key,
      this.readOnly = false,
      this.hintText = "Hint",
      this.prefixIcon,
      this.initialValue,
      this.inputType = TextInputType.text,
      this.minLines = 1,
      this.maxLines = 1,
      this.inputAction = TextInputAction.next,
      this.error,
      this.controller,
      this.postfixIcon,
      this.decoration,
      //  this.cars,
      this.onItemSelect});

  @override
  State<CarSearchField> createState() => _CarSearchFieldState();
}

class _CarSearchFieldState<T> extends State<CarSearchField> {
  late TextEditingController _controller;

  GlobalKey<AutoCompleteTextFieldState<CarResponse>> key =
      GlobalKey<AutoCompleteTextFieldState<CarResponse>>();

  AutoCompleteTextField<CarResponse>? textField;

  CarResponse? selected;

  final List<CarResponse> _cars = [];

  @override
  void initState() {
    _controller =
        widget.controller ?? TextEditingController(text: widget.initialValue);

    _controller.addListener(() {
      if (_controller.text.length > 1) {
        _searchCarsByQuery(_controller.text);
      } else {
        setState(() {
          _cars.clear();
        });
      }
    });

    //print("cars list -> ${widget.cars?.length}");
    super.initState();
  }

  void _searchCarsByQuery(String query) {
    context.read<CarsListViewModel>().searchCarsByQuery(query).then((cars) {
      setState(() {
        _cars.clear();
        _cars.addAll(cars);
      });
    }, onError: (e) {
      setState(() {
        _cars.clear();
      });
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        AutoCompleteTextField<CarResponse>(
          keyboardType: widget.inputType ?? TextInputType.text,
          textInputAction: widget.inputAction ?? TextInputAction.search,
          controller: _controller,
          cursorWidth: 1.5,
          autofocus: false,
          cursorColor: appBlue,
          decoration: widget.decoration ??
              InputDecoration(
                isDense: true,
                contentPadding:
                    const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                prefixIcon: Padding(
                  padding: 8.horizontalPadding,
                  child: widget.prefixIcon != null
                      ? SvgPicture.asset(
                          widget.prefixIcon!,
                          colorFilter:
                              const ColorFilter.mode(appBlack, BlendMode.srcIn),
                          width: 20,
                          height: 20,
                          fit: BoxFit.fill,
                        )
                      : null,
                ),
                suffixIcon: widget.postfixIcon != null
                    ? Padding(
                        padding: const EdgeInsets.only(right: 14.0),
                        child: SvgPicture.asset(
                          widget.postfixIcon!,
                          colorFilter:
                              const ColorFilter.mode(appGray, BlendMode.srcIn),
                          width: 28,
                          height: 24,
                          fit: BoxFit.fill,
                        ),
                      )
                    : null,
                prefixIconConstraints: const BoxConstraints(
                    maxWidth: 36, maxHeight: 36, minWidth: 20, minHeight: 20),
                suffixIconConstraints: const BoxConstraints(
                    maxWidth: 36, maxHeight: 36, minWidth: 20, minHeight: 20),
                prefixIconColor: appGray,
                suffixIconColor: appSlate,
                fillColor: appSlate,
                focusColor: appSlate,
                filled: true,
                hintText: widget.hintText,
                hintStyle: Theme.of(context)
                    .primaryTextTheme
                    .titleSmall
                    ?.copyWith(color: appGray, fontWeight: FontWeight.normal),
                border: const OutlineInputBorder(
                  borderRadius: BorderRadius.all(Radius.circular(8)),
                  borderSide: BorderSide(color: appSlate, width: 0.5),
                ),
                focusedBorder: const OutlineInputBorder(
                  borderRadius: BorderRadius.all(Radius.circular(8)),
                  borderSide: BorderSide(color: appSlate, width: 0.5),
                ),
                enabledBorder: const OutlineInputBorder(
                  borderRadius: BorderRadius.all(Radius.circular(8)),
                  borderSide: BorderSide(color: appSlate, width: 0.5),
                ),
                disabledBorder: const OutlineInputBorder(
                  borderRadius: BorderRadius.all(Radius.circular(8)),
                  borderSide: BorderSide(color: appSlate, width: 0.5),
                ),
              ),
          key: key,
          suggestions: _cars,
          itemSubmitted: (item) => setState(() {
            selected = item;
            if (widget.onItemSelect != null) {
              widget.onItemSelect!(item);
            }
          }),
          itemBuilder: (context, suggestion) => suggestionItem(suggestion),
          itemSorter: (CarResponse a, CarResponse b) {
            return a.title
                .toString()
                .toLowerCase()
                .compareTo(b.title.toString().toLowerCase());
          },
          itemFilter: (CarResponse car, String query) {
            String label = "${car.title}".toLowerCase();
            var filtered = label.contains(query.toLowerCase());
            return filtered;
          },


        ),
        widget.error != null ? 4.height : 0.height,
        // widget.error != null
        //  ?
        Text(
          widget.error != null ? widget.error.toString() : "",
          style:
              Theme.of(context).textTheme.labelMedium?.copyWith(color: appRed),
        )
        //: 0.height
      ],
    );
  }

  Widget suggestionItem(CarResponse car) {
    return Container(
      padding: const EdgeInsets.only(right: 12, top: 3,bottom: 3),
      decoration: const BoxDecoration(
        color: appSlate,
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Row(
            mainAxisSize: MainAxisSize.max,
            crossAxisAlignment: CrossAxisAlignment.center,
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  ClipRRect(
                    borderRadius: BorderRadius.circular(4),
                    child: AppNetworkImage.network(
                      "$baseUrlWithProtocol${car.media?.path}",
                      height: 40,
                      width: 60,
                      fit: BoxFit.fill,
                    ),
                  ),
                  5.width,
                  Text(
                    "${car.title}",
                    //${car.id}
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: Theme.of(context)
                        .textTheme
                        .headlineSmall
                        ?.copyWith(fontSize: 12, fontWeight: FontWeight.w500),
                  ),
                ],
              ),
              const Icon(
                Icons.arrow_forward_rounded,
                color: appBlue,
                size: 20,
              ),
          ],),

          // ListTile(
          //   contentPadding:
          //       const EdgeInsets.symmetric(vertical: 0, horizontal: 12),
          //   visualDensity: const VisualDensity(horizontal: 0, vertical: -4),
          //   leading: ClipRRect(
          //     borderRadius: BorderRadius.circular(4),
          //     child: Image.network(
          //       "$baseUrlWithProtocol${car.media?.path}",
          //       height: 50,
          //       width: 50,
          //       fit: BoxFit.fill,
          //     ),
          //   ),
          //   title: Text(
          //     "${car.title}",
          //     //${car.id}
          //     style: Theme.of(context)
          //         .textTheme
          //         .headlineSmall
          //         ?.copyWith(fontSize: 14, fontWeight: FontWeight.w500),
          //   ),
          //   trailing: const Icon(
          //     Icons.arrow_forward_rounded,
          //     color: appBlue,
          //     size: 20,
          //   ),
          // ),
          //   const Divider(thickness: 0.7, color: appGrayLight,)
          // const Padding(
          //   padding: EdgeInsets.symmetric(horizontal: 16.0),
          //   child: Divider(
          //     thickness: 0.7,
          //     color: appGrayLight,
          //   ),
          // ),
        ],
      ),
    );
  }
}
