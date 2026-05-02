import 'package:flutter/material.dart';
import 'package:table_calendar/table_calendar.dart';

const d_green = Color(0xFF54D3C2);

class CalendarPage extends StatefulWidget {
  @override
  _CalendarPageState createState() => _CalendarPageState();
}

class _CalendarPageState extends State<CalendarPage> {
  DateTime _focusedDay = DateTime.now();
  DateTime? _rangeStart;
  DateTime? _rangeEnd;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.white,
        iconTheme: IconThemeData(color: Colors.black),
      ),
      body: Column(
        children: [
          TableCalendar(
            firstDay: DateTime.utc(2020),
            lastDay: DateTime.utc(2030),
            focusedDay: _focusedDay,

            // 🔥 IMPORTANT
            rangeStartDay: _rangeStart,
            rangeEndDay: _rangeEnd,

            rangeSelectionMode: RangeSelectionMode.toggledOn,

            onRangeSelected: (start, end, focusedDay) {
              setState(() {
                _rangeStart = start;
                _rangeEnd = end;
                _focusedDay = focusedDay;
              });
            },

            calendarStyle: CalendarStyle(
              rangeHighlightColor: d_green.withOpacity(0.3),
              rangeStartDecoration: BoxDecoration(
                color: d_green,
                shape: BoxShape.circle,
              ),
              rangeEndDecoration: BoxDecoration(
                color: d_green,
                shape: BoxShape.circle,
              ),
              todayDecoration: BoxDecoration(
                color: d_green,
                shape: BoxShape.circle,
              ),
            ),
          ),

          SizedBox(height: 20),

          ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: d_green,
              minimumSize: Size(200, 50),
            ),
            onPressed: () {
              Navigator.pop(context);
            },
            child: Text("Apply"),
          ),
        ],
      ),
    );
  }
}
