import 'package:flutter/material.dart';
import 'package:tester/data/search_func.dart';
import 'package:tester/widget/custom_toggel.dart';
import 'package:tester/widget/light_blue_text_field.dart';
import 'package:tester/widget/responce_widget.dart';
import 'package:tester/widget/search_button.dart';
import 'package:tester/widget/two_positioned_button.dart';

class SearchScreen extends StatefulWidget {
  const SearchScreen({super.key});

  @override
  State<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> {
  late TextEditingController _searchController;
  Map<String, String> _searchResults = {};
  List<Widget> _responseWidgets = [];
  bool _realTimeSearch = true;
  bool _isSearchingQuestions =
      true; // Флаг для переключения между вопросами и задачами

  @override
  void initState() {
    super.initState();
    _searchController = TextEditingController();
    _searchController.addListener(_onSearchTextChanged);
  }

  @override
  void dispose() {
    _searchController.removeListener(_onSearchTextChanged);
    _searchController.dispose();
    super.dispose();
  }

  void _onSearchTextChanged() {
    if (_realTimeSearch) {
      _performSearch();
    }
  }

  void _performSearch() {
    final query = _searchController.text.trim();

    setState(() {
      if (query.isEmpty) {
        _searchResults = {};
        _responseWidgets = [];
      } else {
        // Используем соответствующую функцию поиска в зависимости от выбранного режима
        _searchResults = _isSearchingQuestions
            ? findMatchingQuestions(query)
            : findMatchingTasks(query);
        _responseWidgets = _buildResponseWidgets();
      }
    });
  }

  void _toggleRealTimeSearch(bool value) {
    setState(() {
      _realTimeSearch = value;
    });
  }

  void _toggleSearchMode() {
    setState(() {
      _isSearchingQuestions = !_isSearchingQuestions;
      // Очищаем результаты при переключении режима
      //_searchResults = {};
      //_responseWidgets = [];
      //_searchController.clear();
    });
  }

  List<Widget> _buildResponseWidgets() {
    int index = 0;
    return _searchResults.entries.map((entry) {
      return ResponceWidget(
        reqest: entry.key,
        responce: entry.value,
        index: ++index,
      );
    }).toList();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          SizedBox(height: 60),
          Center(
            child: SizedBox(
              height: 50,
              width: MediaQuery.of(context).size.width - 40,
              child: LightBlueTextField(
                controller: _searchController,
                hintText: _isSearchingQuestions
                    ? "Название вопроса"
                    : "Название задачи",
                onSubmitted: (_) => _performSearch(),
              ),
            ),
          ),

          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              CompactModeSwitch(
                isSearchingQuestions: _isSearchingQuestions,
                onToggle: _toggleSearchMode,
              ),

              SizedBox(width: 10),
              SearchButton(function: _performSearch),
              CustomToggel(
                onChange: _toggleRealTimeSearch,
                value: _realTimeSearch,
              ),
            ],
          ),

          Expanded(
            child: _responseWidgets.isEmpty
                ? Center(
                    child: Text(
                      _searchController.text.isEmpty
                          ? "Введите запрос для поиска"
                          : "Ничего не найдено",
                      style: TextStyle(color: Colors.grey, fontSize: 16),
                    ),
                  )
                : ListView.builder(
                    itemCount: _responseWidgets.length,
                    itemBuilder: (context, index) {
                      return _responseWidgets[index];
                    },
                  ),
          ),
        ],
      ),
    );
  }
}
