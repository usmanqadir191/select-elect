import 'package:autocomplete_textfield/autocomplete_textfield.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:select_elect/controller/app_config_controller.dart';
import 'package:select_elect/model/global/global_party_level_model.dart';

class TextFieldWithSuggestion extends StatefulWidget {
  const TextFieldWithSuggestion({super.key});

  @override
  TextFieldWithSuggestionState createState() => TextFieldWithSuggestionState();
}

class TextFieldWithSuggestionState extends State<TextFieldWithSuggestion> {
  late AutoCompleteTextField<GlobalPartyLevelModel> textField;
  GlobalKey<AutoCompleteTextFieldState<GlobalPartyLevelModel>> key =
      GlobalKey();
  String selectedValue = "";

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        children: <Widget>[
          textField = AutoCompleteTextField<GlobalPartyLevelModel>(
            key: key,
            decoration: const InputDecoration(
              labelText: 'Select or enter a value',
            ),
            suggestions: Get.find<AppConfigController>().positions ??
                [] as List<GlobalPartyLevelModel>,
            clearOnSubmit: false,
            itemFilter: (item, query) {
              return item.name!.toLowerCase().startsWith(query.toLowerCase());
            },
            itemSorter: (a, b) {
              return a.name!.compareTo(b.name!);
            },
            itemSubmitted: (item) {
              setState(() {
                selectedValue = item.name!;
                textField.textField?.controller?.text = item.name!;
              });
            },
            itemBuilder: (context, item) {
              return ListTile(
                title: Text(item.name!),
              );
            },
          ),
          const SizedBox(height: 20),
          ElevatedButton(
            onPressed: () {
              // Use the selectedValue here, whether it's from the predefined options or entered by the user.
              print('Selected Value: $selectedValue');
            },
            child: const Text('Submit'),
          ),
        ],
      ),
    );
  }
}
