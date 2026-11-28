enum SessionTab { upcoming, myBookings }

enum SlotStatus { available, booked, blocked, selected }

class SlotModel {
  final int id;
  final int row;
  final int column;
  final SlotStatus status;

  const SlotModel({
    required this.id,
    required this.row,
    required this.column,
    required this.status,
  });

  SlotModel copyWith({SlotStatus? status}) {
    return SlotModel(
      id: id,
      row: row,
      column: column,
      status: status ?? this.status,
    );
  }
}

class LiveSessionModel {
  final String id;
  final String weekTag;
  final String title;
  final String date;
  final String time;
  final int bookedSeats;
  final int totalSeats;
  final bool isUserBooked;

  const LiveSessionModel({
    required this.id,
    this.weekTag = 'Week 2 – Live Session',
    this.title = 'Career Exploration & Pathways',
    this.date = 'Tue, 14 May',
    this.time = '7:00 – 8:00 PM',
    this.bookedSeats = 150,
    this.totalSeats = 200,
    this.isUserBooked = false,
  });

  String get seatsText => 'Seats: $bookedSeats / $totalSeats';

  LiveSessionModel copyWith({
    int? bookedSeats,
    bool? isUserBooked,
  }) {
    return LiveSessionModel(
      id: id,
      weekTag: weekTag,
      title: title,
      date: date,
      time: time,
      bookedSeats: bookedSeats ?? this.bookedSeats,
      totalSeats: totalSeats,
      isUserBooked: isUserBooked ?? this.isUserBooked,
    );
  }
}
