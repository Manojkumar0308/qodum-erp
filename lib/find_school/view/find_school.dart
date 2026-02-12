import 'package:flutter/material.dart';
import 'package:quodum_school_erp/widgets/custom_appBar.dart';
import 'package:quodum_school_erp/widgets/custom_textfield.dart';
import '../../utils/app_colors.dart';
import '../../widgets/custom_text.dart';

class FindSchoolScreen extends StatefulWidget {
  const FindSchoolScreen({super.key});

  @override
  State<FindSchoolScreen> createState() => _FindSchoolScreenState();
}

class _FindSchoolScreenState extends State<FindSchoolScreen> {
  final TextEditingController searchController = TextEditingController();
  final FocusNode _searchFocusNode = FocusNode();

  final List<SchoolModel> schoolList = [
    SchoolModel(
      name: 'Franciscan Female Saints School',
      code: 102345,
      logo: 'assets/images/school_logo.png',
    ),
    SchoolModel(
      name: 'St. Xavier High School',
      code: 102346,
      logo: 'assets/images/school_logo.png',
    ),
    SchoolModel(
      name: 'Delhi Public School',
      code: 102347,
      logo: 'assets/images/school_logo.png',
    ),
    SchoolModel(
      name: 'Ryan International School',
      code: 102348,
      logo: 'assets/images/school_logo.png',
    ),
    SchoolModel(
      name: 'St. Mary Convent School',
      code: 102349,
      logo: 'assets/images/school_logo.png',
    ),
    SchoolModel(
      name: 'Holy Cross Public School',
      code: 102350,
      logo: 'assets/images/school_logo.png',
    ),
    SchoolModel(
      name: 'Modern Public School',
      code: 102351,
      logo: 'assets/images/school_logo.png',
    ),
    SchoolModel(
      name: 'Cambridge International School',
      code: 102352,
      logo: 'assets/images/school_logo.png',
    ),
    SchoolModel(
      name: 'Sacred Heart Academy',
      code: 102353,
      logo: 'assets/images/school_logo.png',
    ),
    SchoolModel(
      name: 'Green Valley School',
      code: 102354,
      logo: 'assets/images/school_logo.png',
    ),
    SchoolModel(
      name: 'Springdale School',
      code: 102355,
      logo: 'assets/images/school_logo.png',
    ),
    SchoolModel(
      name: 'Bright Future School',
      code: 102356,
      logo: 'assets/images/school_logo.png',
    ),
    SchoolModel(
      name: 'Oxford Model School',
      code: 102357,
      logo: 'assets/images/school_logo.png',
    ),
    SchoolModel(
      name: 'Little Flower School',
      code: 102358,
      logo: 'assets/images/school_logo.png',
    ),
    SchoolModel(
      name: 'Blue Bells School',
      code: 102359,
      logo: 'assets/images/school_logo.png',
    ),
    SchoolModel(
      name: 'St. Joseph Academy',
      code: 102360,
      logo: 'assets/images/school_logo.png',
    ),
    SchoolModel(
      name: 'National Public School',
      code: 102361,
      logo: 'assets/images/school_logo.png',
    ),
    SchoolModel(
      name: 'Heritage School',
      code: 102362,
      logo: 'assets/images/school_logo.png',
    ),
    SchoolModel(
      name: 'Sunrise Public School',
      code: 102363,
      logo: 'assets/images/school_logo.png',
    ),
    SchoolModel(
      name: 'Global International School',
      code: 102364,
      logo: 'assets/images/school_logo.png',
    ),
  ];

  List<SchoolModel> filteredList = [];

  bool get isSearching =>
      searchController.text.isNotEmpty && filteredList.isNotEmpty;

  void _onSearch(String value) {
    if (value.isEmpty) {
      setState(() => filteredList.clear());
      return;
    }

    setState(() {
      filteredList = schoolList
          .where(
            (school) =>
                school.name.toLowerCase().contains(value.toLowerCase()) ||
                school.code.toString().contains(value),
          )
          .toList();
    });
  }

  void _clearSearch() {
    setState(() {
      searchController.clear();
      filteredList.clear();
    });
  }

  @override
  void dispose() {
    _searchFocusNode.dispose();
    searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: false,
      backgroundColor: AppColors.backgroundColor,
      appBar: CustomAppBar(title: 'Find Your School or College'),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            CustomTextField(
              controller: searchController,
              focusNode: _searchFocusNode,
              hintText: 'Search school name or code',
              prefix: Icon(Icons.search, color: AppColors.textSecondary),
              suffix: isSearching
                  ? IconButton(
                      icon: Icon(Icons.close, size: 20, color: Colors.grey),
                      onPressed: _clearSearch,
                    )
                  : null,
              onChanged: _onSearch,
            ),

            const SizedBox(height: 8),

            /// 🔥 SEARCH POPUP (COMPACT HEIGHT)
            if (isSearching)
              Container(
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(12),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.08),
                      blurRadius: 10,
                      offset: const Offset(0, 5),
                    ),
                  ],
                ),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    /// HEADER
                    Container(
                      padding: const EdgeInsets.symmetric(vertical: 10),
                      decoration: BoxDecoration(
                        color: AppColors.primaryColor.withOpacity(0.08),
                        borderRadius: const BorderRadius.vertical(
                          top: Radius.circular(12),
                        ),
                      ),
                      child: Center(
                        child: CustomText(
                          text:
                              '${filteredList.length} Search Result${filteredList.length == 1 ? '' : 's'}',
                          fontSize: 13,
                          fontWeight: FontWeight.w600,
                          color: AppColors.primaryColor,
                        ),
                      ),
                    ),

                    /// SEARCH RESULTS LIST
                    LimitedBox(
                      maxHeight: MediaQuery.of(context).size.height * 0.35,
                      child: ListView.builder(
                        shrinkWrap: true,
                        physics: const ClampingScrollPhysics(),
                        padding: EdgeInsets.zero,
                        itemCount: filteredList.length,
                        itemBuilder: (context, index) {
                          return _SchoolTile(
                            school: filteredList[index],
                            onTap: () {
                              searchController.text = filteredList[index].name;
                              FocusScope.of(context).unfocus();
                              setState(() => filteredList.clear());
                            },
                          );
                        },
                      ),
                    ),
                  ],
                ),
              ),

            /// 🔹 DEFAULT FULL LIST (only show when not searching)
            if (!isSearching)
              Expanded(
                child: ListView.builder(
                  itemCount: schoolList.length,
                  itemBuilder: (context, index) {
                    return _SchoolTile(school: schoolList[index]);
                  },
                ),
              ),
          ],
        ),
      ),
    );
  }
}

/// 🔹 SCHOOL TILE
class _SchoolTile extends StatelessWidget {
  final SchoolModel school;
  final VoidCallback? onTap;

  const _SchoolTile({required this.school, this.onTap});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          border: Border(bottom: BorderSide(color: Colors.grey.shade200)),
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            CircleAvatar(
              radius: 24,
              backgroundColor: Colors.grey.shade200,
              child: ClipOval(
                child: Image.asset(
                  school.logo,
                  width: 40,
                  height: 40,
                  fit: BoxFit.cover,
                ),
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    school.name,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    'School Code: ${school.code}',
                    style: TextStyle(fontSize: 12, color: Colors.grey.shade600),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class SchoolModel {
  final String name;
  final int code;
  final String logo;

  SchoolModel({required this.name, required this.code, required this.logo});
}
