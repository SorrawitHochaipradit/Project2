import 'package:flutter/material.dart';
import '../data/mock_data.dart';
import 'cabin_selection_page.dart';

class TicketSelectionPage extends StatelessWidget {
  final String origin;
  final String destination;
  final DateTime date;
  final int passengers;
  final Ticket? oldTicket;

  const TicketSelectionPage({
    super.key,
    required this.origin,
    required this.destination,
    required this.date,
    required this.passengers,
    this.oldTicket,
  });

  // ฟังก์ชันจำลองข้อมูลตารางเดินรถ (อิงข้อมูลจริง รฟท. ทั้งขาไปและขากลับ)
  List<Map<String, dynamic>> getTickets() {
    bool fromBangkok = origin.contains('กรุงเทพ');
    bool toBangkok = destination.contains('กรุงเทพ');

    // ---------------- สายอุบลราชธานี ----------------
    if (destination.contains('อุบล') || origin.contains('อุบล')) {
      if (fromBangkok) {
        // ขาไป: กรุงเทพ -> อุบล
        return [
          {
            'type': 'ด่วนพิเศษ',
            'no': '21',
            'dep': '06:10',
            'arr': '14:00',
            'status': 'ปกติ',
          },
          {
            'type': 'เร็ว',
            'no': '135',
            'dep': '07:10',
            'arr': '18:00',
            'status': 'ล่าช้า 10 น.',
          },
          {
            'type': 'ด่วน',
            'no': '71',
            'dep': '10:35',
            'arr': '19:50',
            'status': 'ปกติ',
          },
          {
            'type': 'เร็ว',
            'no': '139',
            'dep': '19:25',
            'arr': '06:15',
            'status': 'ปกติ',
          },
          {
            'type': 'ด่วนพิเศษ CNR',
            'no': '23',
            'dep': '21:00',
            'arr': '06:35',
            'status': 'ปกติ',
          }, // อีสานวัตนา
          {
            'type': 'เร็ว',
            'no': '141',
            'dep': '23:05',
            'arr': '10:20',
            'status': 'ปกติ',
          },
        ];
      } else {
        // ขากลับ: อุบล -> กรุงเทพ (NEW)
        return [
          {
            'type': 'เร็ว',
            'no': '136',
            'dep': '07:00',
            'arr': '17:55',
            'status': 'ปกติ',
          },
          {
            'type': 'ด่วนพิเศษ',
            'no': '22',
            'dep': '14:50',
            'arr': '22:35',
            'status': 'ปกติ',
          }, // ดีเซลราง
          {
            'type': 'เร็ว',
            'no': '142',
            'dep': '17:35',
            'arr': '04:10',
            'status': 'ล่าช้า 15 น.',
          },
          {
            'type': 'ด่วนพิเศษ CNR',
            'no': '24',
            'dep': '19:00',
            'arr': '04:50',
            'status': 'เต็ม',
          }, // อีสานวัตนา
          {
            'type': 'เร็ว',
            'no': '140',
            'dep': '20:30',
            'arr': '07:10',
            'status': 'ปกติ',
          },
        ];
      }
    }
    // ---------------- สายเชียงใหม่ ----------------
    else if (destination.contains('เชียงใหม่') ||
        origin.contains('เชียงใหม่')) {
      if (fromBangkok) {
        // ขาไป: กรุงเทพ -> เชียงใหม่
        return [
          {
            'type': 'ด่วนพิเศษ',
            'no': '7',
            'dep': '09:05',
            'arr': '19:30',
            'status': 'ปกติ',
          },
          {
            'type': 'เร็ว',
            'no': '109',
            'dep': '14:15',
            'arr': '04:05',
            'status': 'ปกติ',
          },
          {
            'type': 'ด่วนพิเศษ CNR',
            'no': '9',
            'dep': '18:40',
            'arr': '07:15',
            'status': 'เต็ม',
          }, // อุตราวิถี
          {
            'type': 'ด่วนพิเศษ',
            'no': '13',
            'dep': '20:05',
            'arr': '08:40',
            'status': 'ปกติ',
          },
          {
            'type': 'ด่วน',
            'no': '51',
            'dep': '22:30',
            'arr': '12:10',
            'status': 'ล่าช้า 20 น.',
          },
        ];
      } else {
        // ขากลับ: เชียงใหม่ -> กรุงเทพ (NEW)
        return [
          {
            'type': 'เร็ว',
            'no': '102',
            'dep': '06:30',
            'arr': '20:25',
            'status': 'ปกติ',
          },
          {
            'type': 'ด่วนพิเศษ',
            'no': '8',
            'dep': '08:50',
            'arr': '18:55',
            'status': 'ปกติ',
          }, // ดีเซลราง
          {
            'type': 'ด่วน',
            'no': '52',
            'dep': '15:30',
            'arr': '05:10',
            'status': 'ล่าช้า 5 น.',
          },
          {
            'type': 'ด่วนพิเศษ',
            'no': '14',
            'dep': '17:00',
            'arr': '06:10',
            'status': 'ปกติ',
          },
          {
            'type': 'ด่วนพิเศษ CNR',
            'no': '10',
            'dep': '18:00',
            'arr': '06:50',
            'status': 'ปกติ',
          }, // อุตราวิถี
        ];
      }
    }
    // ---------------- สายหาดใหญ่ (ใต้) ----------------
    else if (destination.contains('หาดใหญ่') || origin.contains('หาดใหญ่')) {
      if (fromBangkok) {
        // ขาไป: กรุงเทพ -> หาดใหญ่
        return [
          {
            'type': 'เร็ว',
            'no': '171',
            'dep': '13:10',
            'arr': '06:00',
            'status': 'ปกติ',
          },
          {
            'type': 'ด่วนพิเศษ CNR',
            'no': '31',
            'dep': '14:50',
            'arr': '06:35',
            'status': 'ปกติ',
          }, // ทักษิณารัถย์
          {
            'type': 'ด่วนพิเศษ',
            'no': '37',
            'dep': '15:35',
            'arr': '07:20',
            'status': 'ปกติ',
          },
          {
            'type': 'เร็ว',
            'no': '169',
            'dep': '16:10',
            'arr': '09:18',
            'status': 'ปกติ',
          },
        ];
      } else {
        // ขากลับ: หาดใหญ่ -> กรุงเทพ (NEW)
        return [
          {
            'type': 'เร็ว',
            'no': '172',
            'dep': '16:00',
            'arr': '09:05',
            'status': 'ปกติ',
          },
          {
            'type': 'เร็ว',
            'no': '170',
            'dep': '16:30',
            'arr': '10:50',
            'status': 'ปกติ',
          }, // ปกติมาจากยะลา
          {
            'type': 'ด่วนพิเศษ CNR',
            'no': '32',
            'dep': '17:45',
            'arr': '10:50',
            'status': 'เต็ม',
          }, // ทักษิณารัถย์
          {
            'type': 'ด่วนพิเศษ',
            'no': '38',
            'dep': '18:15',
            'arr': '12:05',
            'status': 'ล่าช้า 30 น.',
          },
        ];
      }
    }
    // ---------------- กรณีอื่นๆ ----------------
    else {
      return [
        {
          'type': 'รถธรรมดา',
          'no': '001',
          'dep': '08:00',
          'arr': '10:00',
          'status': 'ปกติ',
        },
        {
          'type': 'รถเร็ว',
          'no': '002',
          'dep': '10:00',
          'arr': '12:30',
          'status': 'ปกติ',
        },
      ];
    }
  }

  @override
  Widget build(BuildContext context) {
    final tickets = getTickets();
    String routeTitle = '$origin - $destination';

    // ปรับชื่อ Title ให้สวยงามตามเส้นทาง
    if (origin.contains('กรุงเทพ') && destination.contains('อุบล')) {
      routeTitle = 'กรุงเทพอภิวัฒน์ - อุบลราชธานี';
    } else if (origin.contains('อุบล') && destination.contains('กรุงเทพ')) {
      routeTitle = 'อุบลราชธานี - กรุงเทพอภิวัฒน์'; // เพิ่มขากลับ
    } else if (origin.contains('กรุงเทพ') &&
        destination.contains('เชียงใหม่')) {
      routeTitle = 'กรุงเทพอภิวัฒน์ - เชียงใหม่';
    } else if (origin.contains('เชียงใหม่') &&
        destination.contains('กรุงเทพ')) {
      routeTitle = 'เชียงใหม่ - กรุงเทพอภิวัฒน์'; // เพิ่มขากลับ
    } else if (origin.contains('กรุงเทพ') && destination.contains('หาดใหญ่')) {
      routeTitle = 'กรุงเทพอภิวัฒน์ - หาดใหญ่';
    } else if (origin.contains('หาดใหญ่') && destination.contains('กรุงเทพ')) {
      routeTitle = 'หาดใหญ่ - กรุงเทพอภิวัฒน์'; // เพิ่มขากลับ
    }

    return Scaffold(
      appBar: AppBar(
        title: Text(routeTitle, style: const TextStyle(fontSize: 16)),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => Navigator.pop(context),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.home),
            onPressed: () =>
                Navigator.popUntil(context, (route) => route.isFirst),
          ),
        ],
      ),
      body: Column(
        children: [
          // ส่วนหัวแสดงวันที่เดินทาง
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(10),
            color: Colors.grey[200],
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Icon(
                  Icons.calendar_month,
                  color: Color(0xFF8B0000),
                  size: 20,
                ),
                const SizedBox(width: 8),
                Text(
                  'วันที่เดินทาง: ${date.day}/${date.month}/${date.year + 543}',
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                    color: Colors.black87,
                  ),
                ),
              ],
            ),
          ),
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.all(15),
              itemCount: tickets.length,
              itemBuilder: (context, index) {
                final t = tickets[index];

                // เช็คสถานะตั๋ว
                Color statusColor = Colors.green;
                if (t['status'].contains('ล่าช้า')) statusColor = Colors.orange;
                if (t['status'].contains('เต็ม')) statusColor = Colors.red;

                return Card(
                  margin: const EdgeInsets.only(bottom: 15),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(15),
                  ),
                  elevation: 3,
                  child: InkWell(
                    // ถ้าสถานะ "เต็ม" จะกดไม่ได้
                    onTap: t['status'] == 'เต็ม'
                        ? null
                        : () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) => CabinSelectionPage(
                                  origin: origin,
                                  destination: destination,
                                  date: date,
                                  passengers: passengers,
                                  trainInfo: t,
                                  oldTicket: oldTicket,
                                ),
                              ),
                            );
                          },
                    borderRadius: BorderRadius.circular(15),
                    child: Container(
                      padding: const EdgeInsets.all(15),
                      // ถ้าเต็ม ให้พื้นหลังมืดลงนิดหน่อย
                      decoration: t['status'] == 'เต็ม'
                          ? BoxDecoration(
                              color: Colors.grey[100],
                              borderRadius: BorderRadius.circular(15),
                            )
                          : null,
                      child: Row(
                        children: [
                          // Left: Type & No
                          Expanded(
                            flex: 3,
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  t['type'],
                                  style: const TextStyle(
                                    fontWeight: FontWeight.bold,
                                    fontSize: 15,
                                    color: Color(0xFF8B0000),
                                  ),
                                ),
                                const SizedBox(height: 5),
                                Text(
                                  'ขบวน ${t['no']}',
                                  style: const TextStyle(
                                    fontSize: 18,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                                const SizedBox(height: 5),
                                Container(
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 8,
                                    vertical: 2,
                                  ),
                                  decoration: BoxDecoration(
                                    color: statusColor.withOpacity(0.1),
                                    borderRadius: BorderRadius.circular(4),
                                    border: Border.all(
                                      color: statusColor,
                                      width: 0.5,
                                    ),
                                  ),
                                  child: Text(
                                    t['status'],
                                    style: TextStyle(
                                      color: statusColor,
                                      fontSize: 10,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                          // Divider
                          Container(
                            width: 1,
                            height: 60,
                            color: Colors.grey[300],
                          ),
                          const SizedBox(width: 15),
                          // Right: Time & Station
                          Expanded(
                            flex: 5,
                            child: Column(
                              children: [
                                Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    Text(
                                      t['dep'],
                                      style: const TextStyle(
                                        fontSize: 20,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                    const Icon(
                                      Icons.arrow_right_alt,
                                      color: Colors.grey,
                                    ),
                                    Text(
                                      t['arr'],
                                      style: const TextStyle(
                                        fontSize: 20,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                  ],
                                ),
                                const SizedBox(height: 5),
                                Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    // ใช้ Flexible เพื่อป้องกัน text ล้นจอ
                                    Flexible(
                                      child: Text(
                                        origin.split(' ')[0],
                                        overflow: TextOverflow.ellipsis,
                                        style: const TextStyle(
                                          fontSize: 10,
                                          color: Colors.grey,
                                        ),
                                      ),
                                    ),
                                    Flexible(
                                      child: Text(
                                        destination.split(' ')[0],
                                        overflow: TextOverflow.ellipsis,
                                        style: const TextStyle(
                                          fontSize: 10,
                                          color: Colors.grey,
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ),
                          // Arrow Icon
                          if (t['status'] != 'เต็ม')
                            const Icon(Icons.chevron_right, color: Colors.grey),
                        ],
                      ),
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
