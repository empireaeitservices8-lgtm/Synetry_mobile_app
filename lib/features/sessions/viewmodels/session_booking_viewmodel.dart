import 'package:flutter/material.dart';
import '../models/session_model.dart';

class SessionBookingViewModel extends ChangeNotifier {
  SessionTab _activeTab = SessionTab.upcoming;
  int? _selectedSlotId;
  bool _isBooking = false;

  LiveSessionModel _currentSession = const LiveSessionModel(
    id: 'session_week_2',
    weekTag: 'Week 2 – Live Session',
    title: 'Career Exploration & Pathways',
    date: 'Tue, 14 May',
    time: '7:00 – 8:00 PM',
    bookedSeats: 150,
    totalSeats: 200,
  );

  final List<LiveSessionModel> _myBookings = [];

  late List<SlotModel> _slots;

  SessionBookingViewModel() {
    _initializeSlots();
  }

  SessionTab get activeTab => _activeTab;
  int? get selectedSlotId => _selectedSlotId;
  bool get isBooking => _isBooking;
  LiveSessionModel get currentSession => _currentSession;
  List<LiveSessionModel> get myBookings => _myBookings;
  List<SlotModel> get slots => _slots;
  bool get hasSelectedSlot => _selectedSlotId != null;

  void _initializeSlots() {
    // 6 columns x 4 rows = 24 slots
    // In reference image: row 2 column 4 (1-based: row 1, col 3 in 0-index) is booked
    _slots = List.generate(24, (index) {
      final row = index ~/ 6;
      final col = index % 6;

      // Slot at row 1, col 3 is pre-booked as shown in the reference image
      if (row == 1 && col == 3) {
        return SlotModel(
          id: index,
          row: row,
          column: col,
          status: SlotStatus.booked,
        );
      }

      return SlotModel(
        id: index,
        row: row,
        column: col,
        status: SlotStatus.available,
      );
    });
  }

  void setActiveTab(SessionTab tab) {
    if (_activeTab != tab) {
      _activeTab = tab;
      notifyListeners();
    }
  }

  void toggleSlot(int slotId) {
    final slot = _slots.firstWhere((s) => s.id == slotId);
    if (slot.status == SlotStatus.booked || slot.status == SlotStatus.blocked) {
      return; // Disabled
    }

    if (_selectedSlotId == slotId) {
      // Unselect
      _selectedSlotId = null;
    } else {
      // Select this slot
      _selectedSlotId = slotId;
    }
    notifyListeners();
  }

  Future<bool> bookSeat() async {
    if (_selectedSlotId == null) {
      return false;
    }

    _isBooking = true;
    notifyListeners();

    // Simulate booking API call
    await Future<void>.delayed(const Duration(milliseconds: 600));

    final bookedIndex = _selectedSlotId!;
    _slots = _slots.map((s) {
      if (s.id == bookedIndex) {
        return s.copyWith(status: SlotStatus.booked);
      }
      return s;
    }).toList();

    _currentSession = _currentSession.copyWith(
      bookedSeats: _currentSession.bookedSeats + 1,
      isUserBooked: true,
    );

    _myBookings.add(_currentSession);
    _selectedSlotId = null;
    _isBooking = false;
    notifyListeners();

    return true;
  }
}
