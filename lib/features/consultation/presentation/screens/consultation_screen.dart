import 'package:flutter/material.dart';
import 'package:drcnsult/data/models/consultation_model.dart';
import 'package:drcnsult/core/utils/date_utils.dart';
import 'package:drcnsult/core/widgets/custom_button.dart';

class ConsultationScreen extends StatefulWidget {
  const ConsultationScreen({super.key});

  @override
  State<ConsultationScreen> createState() => _ConsultationScreenState();
}

class _ConsultationScreenState extends State<ConsultationScreen>
    with AutomaticKeepAliveClientMixin {
  final List<ConsultationModel> _consultations = [];
  bool _isLoading = false;

  @override
  bool get wantKeepAlive => true;

  @override
  void initState() {
    super.initState();
    _loadConsultations();
  }

  Future<void> _loadConsultations() async {
    setState(() => _isLoading = true);

    // TODO: Replace with actual API call
    await Future.delayed(const Duration(seconds: 1));

    // Mock data
    final mockConsultations = [
      ConsultationModel(
        id: '1',
        userId: 'user1',
        doctorId: 'doc1',
        doctorName: 'Dr. Sarah Johnson',
        type: ConsultationType.videoCall,
        status: ConsultationStatus.scheduled,
        scheduledAt: DateTime.now().add(const Duration(days: 2)),
        durationMinutes: 30,
        amount: 500.0,
        isPaid: true,
        createdAt: DateTime.now().subtract(const Duration(days: 1)),
      ),
      ConsultationModel(
        id: '2',
        userId: 'user1',
        doctorId: 'doc2',
        doctorName: 'Dr. Michael Chen',
        type: ConsultationType.chat,
        status: ConsultationStatus.completed,
        scheduledAt: DateTime.now().subtract(const Duration(days: 5)),
        startedAt: DateTime.now().subtract(const Duration(days: 5)),
        endedAt: DateTime.now().subtract(const Duration(days: 5, hours: -1)),
        durationMinutes: 60,
        amount: 300.0,
        isPaid: true,
        rating: 5.0,
        createdAt: DateTime.now().subtract(const Duration(days: 6)),
      ),
    ];

    setState(() {
      _consultations.addAll(mockConsultations);
      _isLoading = false;
    });
  }

  Color _getStatusColor(ConsultationStatus status) {
    switch (status) {
      case ConsultationStatus.scheduled:
        return Colors.blue;
      case ConsultationStatus.ongoing:
        return Colors.green;
      case ConsultationStatus.completed:
        return Colors.grey;
      case ConsultationStatus.cancelled:
        return Colors.red;
      default:
        return Colors.orange;
    }
  }

  String _getStatusText(ConsultationStatus status) {
    return status.name.toUpperCase();
  }

  @override
  Widget build(BuildContext context) {
    super.build(context);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Consultations'),
      ),
      body: _isLoading && _consultations.isEmpty
          ? const Center(child: CircularProgressIndicator())
          : _consultations.isEmpty
              ? Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(
                        Icons.video_call_outlined,
                        size: 80,
                        color: Colors.grey[400],
                      ),
                      const SizedBox(height: 16),
                      Text(
                        'No consultations yet',
                        style: Theme.of(context).textTheme.titleMedium?.copyWith(
                              color: Colors.grey,
                            ),
                      ),
                      const SizedBox(height: 24),
                      CustomButton(
                        text: 'Book Consultation',
                        onPressed: _showBookingSheet,
                        width: 200,
                      ),
                    ],
                  ),
                )
              : ListView.builder(
                  itemCount: _consultations.length,
                  padding: const EdgeInsets.all(16),
                  itemBuilder: (context, index) {
                    final consultation = _consultations[index];
                    return Card(
                      margin: const EdgeInsets.only(bottom: 16),
                      child: Padding(
                        padding: const EdgeInsets.all(16),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              children: [
                                CircleAvatar(
                                  backgroundColor: Theme.of(context).primaryColor,
                                  child: Text(
                                    consultation.doctorName
                                            ?.substring(0, 1)
                                            .toUpperCase() ??
                                        'D',
                                    style: const TextStyle(color: Colors.white),
                                  ),
                                ),
                                const SizedBox(width: 12),
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        consultation.doctorName ?? 'Unknown',
                                        style: Theme.of(context)
                                            .textTheme
                                            .titleMedium
                                            ?.copyWith(
                                              fontWeight: FontWeight.bold,
                                            ),
                                      ),
                                      Text(
                                        consultation.type.name.toUpperCase(),
                                        style:
                                            Theme.of(context).textTheme.bodySmall,
                                      ),
                                    ],
                                  ),
                                ),
                                Container(
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 12,
                                    vertical: 6,
                                  ),
                                  decoration: BoxDecoration(
                                    color: _getStatusColor(consultation.status),
                                    borderRadius: BorderRadius.circular(12),
                                  ),
                                  child: Text(
                                    _getStatusText(consultation.status),
                                    style: const TextStyle(
                                      color: Colors.white,
                                      fontSize: 10,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                            const Divider(height: 24),
                            Row(
                              children: [
                                const Icon(Icons.calendar_today, size: 16),
                                const SizedBox(width: 8),
                                Text(
                                  consultation.scheduledAt != null
                                      ? AppDateUtils.formatDateTime(
                                          consultation.scheduledAt!)
                                      : 'Not scheduled',
                                  style: Theme.of(context).textTheme.bodyMedium,
                                ),
                              ],
                            ),
                            const SizedBox(height: 8),
                            Row(
                              children: [
                                const Icon(Icons.access_time, size: 16),
                                const SizedBox(width: 8),
                                Text(
                                  '${consultation.durationMinutes} minutes',
                                  style: Theme.of(context).textTheme.bodyMedium,
                                ),
                              ],
                            ),
                            const SizedBox(height: 8),
                            Row(
                              children: [
                                const Icon(Icons.payment, size: 16),
                                const SizedBox(width: 8),
                                Text(
                                  '₹${consultation.amount.toStringAsFixed(0)}',
                                  style: Theme.of(context)
                                      .textTheme
                                      .bodyMedium
                                      ?.copyWith(
                                        fontWeight: FontWeight.bold,
                                      ),
                                ),
                                const SizedBox(width: 8),
                                if (consultation.isPaid)
                                  const Chip(
                                    label: Text('PAID',
                                        style: TextStyle(fontSize: 10)),
                                    backgroundColor: Colors.green,
                                    labelStyle: TextStyle(color: Colors.white),
                                    padding: EdgeInsets.zero,
                                  ),
                              ],
                            ),
                            if (consultation.status ==
                                ConsultationStatus.scheduled) ...[
                              const SizedBox(height: 16),
                              SizedBox(
                                width: double.infinity,
                                child: ElevatedButton(
                                  onPressed: () {
                                    // TODO: Join consultation
                                  },
                                  child: const Text('Join Consultation'),
                                ),
                              ),
                            ],
                          ],
                        ),
                      ),
                    );
                  },
                ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: _showBookingSheet,
        icon: const Icon(Icons.add),
        label: const Text('Book Now'),
      ),
    );
  }

  void _showBookingSheet() {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      builder: (context) {
        return Padding(
          padding: EdgeInsets.only(
            bottom: MediaQuery.of(context).viewInsets.bottom,
          ),
          child: Container(
            padding: const EdgeInsets.all(24),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Text(
                  'Book Consultation',
                  style: Theme.of(context).textTheme.titleLarge,
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 24),
                ListTile(
                  leading: const Icon(Icons.chat),
                  title: const Text('Chat Consultation'),
                  subtitle: const Text('₹300/hour'),
                  trailing: const Icon(Icons.arrow_forward_ios, size: 16),
                  onTap: () {
                    Navigator.pop(context);
                    // TODO: Navigate to booking
                  },
                ),
                ListTile(
                  leading: const Icon(Icons.phone),
                  title: const Text('Audio Call'),
                  subtitle: const Text('₹400/hour'),
                  trailing: const Icon(Icons.arrow_forward_ios, size: 16),
                  onTap: () {
                    Navigator.pop(context);
                    // TODO: Navigate to booking
                  },
                ),
                ListTile(
                  leading: const Icon(Icons.video_call),
                  title: const Text('Video Call'),
                  subtitle: const Text('₹500/hour'),
                  trailing: const Icon(Icons.arrow_forward_ios, size: 16),
                  onTap: () {
                    Navigator.pop(context);
                    // TODO: Navigate to booking
                  },
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
