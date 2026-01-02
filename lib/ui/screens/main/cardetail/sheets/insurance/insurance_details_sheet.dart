import 'package:autorent/app/res/colors.dart';
import 'package:autorent/ui/components/app_filled_button.dart';
import 'package:autorent/ui/screens/main/cardetail/components/insurance_card.dart';
import 'package:autorent/ui/screens/main/cardetail/sheets/insurance/components/item_insurance_detail.dart';
import 'package:autorent/ui/utils/extensions.dart';
import 'package:flutter/material.dart';

class InsuranceDetailsSheet extends StatefulWidget {
  const InsuranceDetailsSheet({super.key});

  @override
  State<InsuranceDetailsSheet> createState() => _InsuranceDetailsSheetState();
}

class _InsuranceDetailsSheetState extends State<InsuranceDetailsSheet> {
  late InsuranceType _selectedValue;

  @override
  void initState() {
    _selectedValue = InsuranceType.none;
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: appSlate,
      body: Column(mainAxisSize: MainAxisSize.max, children: [
        45.height,
        AppBar(
          backgroundColor: appSlate,
          surfaceTintColor: appSlate,
          leading: InkWell(
              onTap: () {
                Navigator.of(context).pop();
              },
              customBorder: const CircleBorder(),
              child: const Icon(
                Icons.close,
                size: 24,
              )),
          title: Text(
            "Insurance",
            style: Theme
                .of(context)
                .textTheme
                .headlineSmall
                ?.copyWith(
                color: appBlack, fontSize: 18, fontWeight: FontWeight.w600),
          ),
        ),
        Expanded(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 12.0),
            child: ListView.builder(
              itemBuilder: (ctx, index) {
                return ItemInsuranceDetail(
                    groupValue: _selectedValue,
                    currentValue: InsuranceType.values[index],
                    onSelect: (type) {
                      setState(() {
                        _selectedValue = type!;
                      });
                    });
              }, itemCount: InsuranceType.values.length,),
          ),
        ),
        Material(
          elevation: 2,
          child: Container(
            decoration:  BoxDecoration(color: appWhite,boxShadow: [
              BoxShadow(
                color: appGray.withOpacity(0.1),
                spreadRadius: 1.3,
                blurRadius: 6,
                offset: const Offset(0, -3), // changes position of shadow
              ),
            ]),
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 20),
            child: Column(
              children: [
                AppFilledButton(child: Text("Ok", style: Theme
                  .of(context)
                  .textTheme
                  .labelLarge
                  ?.copyWith(color: appWhite),), onPressed: (){
                  Navigator.of(context).pop();
                }),
                15.height,
              ],
            ),),
        ),
      ]),
    );
  }
}
