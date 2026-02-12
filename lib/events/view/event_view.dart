import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../routes/routes_name.dart';
import '../../utils/app_colors.dart';

import '../../widgets/custom_appBar.dart';
import '../../widgets/event_calender_widget.dart';

class EventView extends StatefulWidget {
  const EventView({super.key});

  @override
  State<EventView> createState() => _EventViewState();
}

class _EventViewState extends State<EventView> {
  late List<Map<String, dynamic>> allEvents;
  late DateTime _focusedMonth;
  List<Map<String, dynamic>> visibleEvents = [];

  final Map<String, dynamic> schoolEventsData = {
    "status": true,
    "message": "School events fetched successfully",
    "data": [
      {
        "eventId": 101,
        "title": "Annual Sports Day 2026",
        "description":
            "The school is proud to announce the Annual Sports Day 2026, aimed at promoting physical fitness, teamwork, and sportsmanship among students. The event will include track and field competitions, team sports, and special performances. Parents are cordially invited to witness the event and encourage participants.",
        "eventType": "Sports",
        "eventDate": "2026-01-15",
        "eventTime": "08:00 AM - 01:00 PM",
        "venue": "School Main Playground",
        "audience": "All Students & Parents",
        "organizer": "Sports Department",
        "registrationRequired": false,
        "image": "https://images.unsplash.com/photo-1521412644187-c49fa049e84d",
        "status": "upcoming",
      },
      {
        "eventId": 102,
        "title": "Inter-School Debate Competition",
        "description":
            "An inter-school debate competition will be hosted on campus to enhance students' public speaking, critical thinking, and communication skills. Selected students will represent the school and compete with participants from other reputed institutions.",
        "eventType": "Academic",
        "eventDate": "2026-01-20",
        "eventTime": "10:00 AM - 02:00 PM",
        "venue": "School Auditorium",
        "audience": "Selected Students",
        "organizer": "English Department",
        "registrationRequired": true,
        "image": "https://images.unsplash.com/photo-1543269865-cbf427effbad",
        "status": "upcoming",
      },
      {
        "eventId": 103,
        "title": "Annual Cultural Fest",
        "description":
            "The Annual Cultural Fest celebrates the rich cultural diversity of the school. Students will participate in dance, music, drama, and art performances. The event provides a platform for students to showcase creativity and confidence.",
        "eventType": "Cultural",
        "eventDate": "2026-02-05",
        "eventTime": "09:30 AM - 03:30 PM",
        "venue": "Open Air Stage",
        "audience": "All Students & Parents",
        "organizer": "Cultural Committee",
        "registrationRequired": false,
        "image": "https://images.unsplash.com/photo-1508609349937-5ec4ae374ebf",
        "status": "upcoming",
      },
      {
        "eventId": 104,
        "title": "Science Exhibition & Model Display",
        "description":
            "The Science Exhibition aims to promote innovation and scientific curiosity among students. Participants will display working models and research projects evaluated by external judges and subject experts.",
        "eventType": "Science",
        "eventDate": "2026-02-12",
        "eventTime": "10:00 AM - 01:00 PM",
        "venue": "School Science Block",
        "audience": "Students & Faculty",
        "organizer": "Science Department",
        "registrationRequired": true,
        "image": "https://images.unsplash.com/photo-1581090700227-1e37b190418e",
        "status": "upcoming",
      },
      {
        "eventId": 105,
        "title": "Career Guidance & Counseling Session",
        "description":
            "A career guidance session will be conducted for senior students to help them understand career options, competitive exams, and future academic pathways. Renowned career counselors will address students' queries.",
        "eventType": "Guidance",
        "eventDate": "2026-02-18",
        "eventTime": "11:00 AM - 01:00 PM",
        "venue": "Seminar Hall",
        "audience": "Grades 9–12",
        "organizer": "Counseling Cell",
        "registrationRequired": false,
        "image": "https://images.unsplash.com/photo-1521737604893-d14cc237f11d",
        "status": "upcoming",
      },
      {
        "eventId": 106,
        "title": "Annual Health & Wellness Camp",
        "description":
            "The Health and Wellness Camp focuses on students' physical and mental well-being. Medical professionals will conduct health screenings and awareness sessions for students.",
        "eventType": "Health",
        "eventDate": "2026-02-25",
        "eventTime": "09:00 AM - 02:00 PM",
        "venue": "School Medical Room",
        "audience": "All Students",
        "organizer": "Medical Department",
        "registrationRequired": false,
        "image": "https://images.unsplash.com/photo-1580281657527-47f249e8f2d2",
        "status": "upcoming",
      },
      {
        "eventId": 107,
        "title": "Educational Field Trip",
        "description":
            "An educational field trip has been planned to provide students with practical exposure and learning beyond classrooms. Safety measures and supervision will be ensured throughout the trip.",
        "eventType": "Educational",
        "eventDate": "2026-03-05",
        "eventTime": "07:00 AM - 06:00 PM",
        "venue": "Outside Campus",
        "audience": "Grades 6–8",
        "organizer": "School Management",
        "registrationRequired": true,
        "image": "https://images.unsplash.com/photo-1509062522246-3755977927d7",
        "status": "upcoming",
      },
      {
        "eventId": 108,
        "title": "Annual Day Celebration",
        "description":
            "The Annual Day Celebration marks the achievements of students and the institution. The event will feature cultural performances, award distribution, and an address by the school principal.",
        "eventType": "Celebration",
        "eventDate": "2026-03-15",
        "eventTime": "05:00 PM - 08:00 PM",
        "venue": "School Auditorium",
        "audience": "All Students & Parents",
        "organizer": "School Management",
        "registrationRequired": false,
        "image": "https://images.unsplash.com/photo-1515162305281-7dc03a2ed94b",
        "status": "upcoming",
      },
      {
        "eventId": 109,
        "title": "Environment Awareness Drive",
        "description":
            "The Environment Awareness Drive aims to educate students about sustainability, cleanliness, and environmental responsibility through activities such as plantation and cleanliness campaigns.",
        "eventType": "Awareness",
        "eventDate": "2026-03-22",
        "eventTime": "09:00 AM - 12:00 PM",
        "venue": "School Campus",
        "audience": "All Students",
        "organizer": "Eco Club",
        "registrationRequired": false,
        "image": "https://images.unsplash.com/photo-1501004318641-b39e6451bec6",
        "status": "upcoming",
      },
      {
        "eventId": 110,
        "title": "Workshop on Digital Safety & Cyber Awareness",
        "description":
            "A workshop on digital safety and cyber awareness will be conducted to educate students about responsible internet usage, cyber threats, and online privacy protection.",
        "eventType": "Workshop",
        "eventDate": "2026-03-28",
        "eventTime": "10:30 AM - 12:30 PM",
        "venue": "Computer Lab",
        "audience": "Grades 7–12",
        "organizer": "IT Department",
        "registrationRequired": true,
        "image": "https://images.unsplash.com/photo-1518770660439-4636190af475",
        "status": "upcoming",
      },
    ],
  };
  void _filterEvents() {
    visibleEvents = allEvents.where((e) {
      final d = DateTime.parse(e['eventDate']);
      return d.year == _focusedMonth.year && d.month == _focusedMonth.month;
    }).toList();
    setState(() {});
  }

  @override
  void initState() {
    super.initState();

    allEvents = List<Map<String, dynamic>>.from(schoolEventsData['data']);

    final firstDate = DateTime.parse(allEvents.first['eventDate']);
    _focusedMonth = DateTime(firstDate.year, firstDate.month);

    _filterEvents();
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final events = schoolEventsData['data'];
    return Scaffold(
      appBar: CustomAppBar(title: 'Events', borderRadius: 0, height: 130),
      extendBodyBehindAppBar: true,
      body: Container(
        decoration: BoxDecoration(gradient: AppColors.themeGradient),
      ),
      bottomSheet: SafeArea(
        child: Container(
          height: size.height * 0.86,
          width: size.width,
          padding: const EdgeInsets.fromLTRB(20, 16, 20, 20),
          decoration: const BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.vertical(top: Radius.circular(32)),
          ),
          child: SafeArea(
            child: Column(
              children: [
                SchoolEventCalendar(
                  isAttenDance: false,
                  events: List<Map<String, dynamic>>.from(events),
                  currentMonth: _focusedMonth,
                  onMonthChanged: (month) {
                    _focusedMonth = month;
                    _filterEvents();
                  },
                ),
                SizedBox(height: 20),
                Expanded(
                  child: ListView.builder(
                    itemCount: visibleEvents.length,
                    itemBuilder: (_, i) {
                      return EventDateCard(
                        event: visibleEvents[i],
                        onTap: () {
                          context.push(
                            RoutesName.eventDetail,
                            extra: visibleEvents[i],
                          );
                        },
                      );
                    },
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class EventDateCard extends StatelessWidget {
  final Map<String, dynamic> event;
  final VoidCallback onTap;

  const EventDateCard({super.key, required this.event, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      borderRadius: BorderRadius.circular(16),
      onTap: onTap,
      child: Container(
        margin: const EdgeInsets.only(bottom: 14),
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(.06),
              blurRadius: 12,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            /// DATE BOX
            Container(
              width: 52,
              padding: const EdgeInsets.symmetric(vertical: 8),
              decoration: BoxDecoration(
                color: AppColors.progressBarColor,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Column(
                children: [
                  Text(
                    _day(event['eventDate']),
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: AppColors.backgroundColor,
                    ),
                  ),
                  Text(
                    _month(event['eventDate']),
                    style: TextStyle(
                      fontSize: 12,
                      color: AppColors.backgroundColor,
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(width: 12),

            /// DETAILS
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    event['title'],
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const SizedBox(height: 5),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.start,
                    children: [
                      const Icon(
                        Icons.access_time,
                        size: 18,
                        color: AppColors.profilegreyText,
                      ),
                      const SizedBox(width: 4),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Container(
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(10),
                              color: Colors.green,
                            ),
                            child: Padding(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 10.0,
                                vertical: 2,
                              ),
                              child: Text(
                                event['eventTime'],
                                style: TextStyle(
                                  fontSize: 12,
                                  color: AppColors.backgroundColor,
                                  fontStyle: FontStyle.italic,
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                      Spacer(),
                      InkWell(
                        onTap: onTap,
                        child: Icon(
                          Icons.chevron_right,
                          color: AppColors.profilegreyText,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 5),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.start,
                    children: [
                      Icon(
                        Icons.school,
                        size: 18,
                        color: AppColors.profilegreyText,
                      ),
                      SizedBox(width: 6),
                      Text(
                        event['eventType'],
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(
                          fontSize: 12,
                          color: AppColors.profilegreyText,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      Spacer(),
                      Container(
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(10),
                          color: AppColors.progressBarColor,
                        ),
                        child: Padding(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 10.0,
                            vertical: 3,
                          ),
                          child: Text(
                            event['status'].toString().toUpperCase(),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: TextStyle(fontSize: 12, color: Colors.white),
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  String _day(String date) => DateTime.parse(date).day.toString();
  String _month(String date) => [
    "Jan",
    "Feb",
    "Mar",
    "Apr",
    "May",
    "Jun",
    "Jul",
    "Aug",
    "Sep",
    "Oct",
    "Nov",
    "Dec",
  ][DateTime.parse(date).month - 1];
}
