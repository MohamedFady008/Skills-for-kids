import 'package:auto_size_text/auto_size_text.dart';
import 'package:flutter/material.dart';

class RadioGroupController extends ChangeNotifier {
  int? _groupValue;

  int? get groupValue => _groupValue;

  set groupValue(int? value) {
    _groupValue = value;
    notifyListeners();
  }
}

class Answer2 extends StatefulWidget {
  final String text;
  final int? choiceValue;
  final bool isOnlyChoose;
  final ValueChanged<int?>? onSelected;
  final RadioGroupController? controller;

  const Answer2({
    super.key,
    required this.text,
    this.choiceValue,
    required this.isOnlyChoose,
    this.onSelected,
    this.controller,
  });

  @override
  Answer2Widget createState() => Answer2Widget();
}

class Answer2Widget extends State<Answer2> {
  late String myText;
  bool? value = false;
  int? choiceValue;
  late VoidCallback listener;

  @override
  void initState() {
    super.initState();
    myText = widget.text;
    choiceValue = widget.choiceValue;

    if (widget.isOnlyChoose) {
      listener = () {
        if (widget.controller?.groupValue != choiceValue) {
          if (mounted) {
            setState(() {
              value = false;
            });
          }
        }
      };
      widget.controller?.addListener(listener);
    }
  }

  @override
  void dispose() {
    if (widget.isOnlyChoose) {
      widget.controller?.removeListener(listener);
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    double screenWidth = MediaQuery.of(context).size.width;
    return Padding(
      padding: const EdgeInsets.only(
        top: 20,
        right: 20,
        left: 20,
      ),
      child: Container(
        height: 50,
        width: screenWidth * .7,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(25),
          border: Border.all(color: const Color(0xff1b4b62), width: 2),
        ),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 25),
          child: Row(
            textDirection: TextDirection.rtl,
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                child: AutoSizeText(
                  myText,
                  textDirection: TextDirection.rtl,
                  maxLines: 3,
                  minFontSize: 6,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
              widget.isOnlyChoose
                  ? RadioGroup<int?>(
                      groupValue: widget.controller?.groupValue,
                      onChanged: (int? newValue) {
                        setState(
                          () {
                            widget.controller?.groupValue = newValue;
                            widget.onSelected?.call(newValue);
                          },
                        );
                      },
                      child: Radio<int?>(
                        value: choiceValue,
                        activeColor: const Color(0xff1b4b62),
                      ),
                    )
                  : Checkbox(
                      value: value,
                      activeColor: const Color(0xff1b4b62),
                      onChanged: (bool? newValue) {
                        setState(() {
                          value = newValue;
                          if (newValue == true) {
                            widget.onSelected?.call(choiceValue);
                          } else {
                            widget.onSelected?.call(null);
                          }
                        });
                      },
                    ),
            ],
          ),
        ),
      ),
    );
  }
}
