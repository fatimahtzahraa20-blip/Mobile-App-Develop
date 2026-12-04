
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import '../services/database_service.dart';

class HistoryScreen extends StatefulWidget {
  const HistoryScreen({super.key});

  @override
  State<HistoryScreen> createState() => _HistoryScreenState();
}

class _HistoryScreenState extends State<HistoryScreen> {
  List<Map<String, dynamic>> _history = [];

  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    loadHistory();
  }

  // Load saved weather records from SQLite.
  Future<void> loadHistory() async {
    setState(() {
      _isLoading = true;
    });

    try {
      final records =
      await DatabaseService.instance.getWeatherHistory();

      if (!mounted) return;

      setState(() {
        _history = records;
        _isLoading = false;
      });
    } catch (e) {
      debugPrint('History loading error: $e');

      if (!mounted) return;

      setState(() {
        _isLoading = false;
      });
    }
  }

  // Clear all saved weather records.
  Future<void> clearHistory() async {
    if (_history.isEmpty) return;

    final confirm = await showDialog<bool>(
      context: context,
      builder: (context) {
        return AlertDialog(
          backgroundColor: const Color(0xFF142D4C),
          title: const Text(
            'Clear Weather History?',
            style: TextStyle(color: Colors.white),
          ),
          content: const Text(
            'This will permanently delete all saved weather records.',
            style: TextStyle(color: Colors.white70),
          ),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(context, false);
              },
              child: const Text('Cancel'),
            ),
            TextButton(
              onPressed: () {
                Navigator.pop(context, true);
              },
              child: const Text(
                'Clear',
                style: TextStyle(color: Colors.redAccent),
              ),
            ),
          ],
        );
      },
    );

    if (confirm != true) return;

    await DatabaseService.instance.clearWeatherHistory();

    await loadHistory();

    if (!mounted) return;

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Weather history cleared'),
      ),
    );
  }

  // Safely format date and time.
  String formatDate(dynamic value) {
    if (value == null) return 'Date unavailable';

    try {
      final date = DateTime.parse(value.toString()).toLocal();

      return DateFormat('dd MMM yyyy, hh:mm a').format(date);
    } catch (_) {
      return value.toString();
    }
  }

  String formatNumber(dynamic value, {int decimals = 1}) {
    if (value is num) {
      return value.toStringAsFixed(decimals);
    }

    return '--';
  }

  Widget buildHistoryCard(Map<String, dynamic> record) {
    final city = record['cityName']?.toString() ?? 'Unknown city';

    final description =
        record['description']?.toString() ?? 'Weather record';

    final temperature = formatNumber(record['temperature']);

    final humidity = formatNumber(
      record['humidity'],
      decimals: 0,
    );

    final wind = formatNumber(record['windSpeed']);

    return Container(
      margin: const EdgeInsets.only(bottom: 14),
      padding: const EdgeInsets.all(17),

      decoration: BoxDecoration(
        color: const Color(0xFF142D4C),
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: Colors.white10),
      ),

      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const CircleAvatar(
                backgroundColor: Color(0xFF203F61),
                child: Icon(
                  Icons.cloud,
                  color: Color(0xFF43B7FF),
                ),
              ),

              const SizedBox(width: 12),

              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      city,
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 17,
                        fontWeight: FontWeight.bold,
                      ),
                    ),

                    Text(
                      formatDate(record['time']),
                      style: const TextStyle(
                        color: Colors.white54,
                        fontSize: 11,
                      ),
                    ),
                  ],
                ),
              ),

              Text(
                '$temperature°C',
                style: const TextStyle(
                  color: Color(0xFF43B7FF),
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),

          const SizedBox(height: 14),

          Text(
            description,
            style: const TextStyle(
              color: Colors.white70,
              fontSize: 14,
            ),
          ),

          const SizedBox(height: 16),

          const Divider(color: Colors.white12),

          const SizedBox(height: 10),

          Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              buildDetail(
                Icons.water_drop,
                'Humidity',
                '$humidity%',
              ),

              buildDetail(
                Icons.air,
                'Wind',
                '$wind km/h',
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget buildDetail(
      IconData icon,
      String title,
      String value,
      ) {
    return Row(
      children: [
        Icon(
          icon,
          color: const Color(0xFF43B7FF),
          size: 19,
        ),

        const SizedBox(width: 7),

        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              title,
              style: const TextStyle(
                color: Colors.white54,
                fontSize: 11,
              ),
            ),

            Text(
              value,
              style: const TextStyle(
                color: Colors.white,
                fontSize: 13,
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF081B33),

      appBar: AppBar(
        backgroundColor: const Color(0xFF081B33),
        title: const Text(
          'Weather History',
          style: TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
          ),
        ),

        actions: [
          IconButton(
            onPressed: _history.isEmpty ? null : clearHistory,
            tooltip: 'Clear history',
            icon: const Icon(
              Icons.delete_outline,
              color: Colors.redAccent,
            ),
          ),
        ],
      ),

      body: _isLoading
          ? const Center(
        child: CircularProgressIndicator(
          color: Color(0xFF43B7FF),
        ),
      )
          : _history.isEmpty
          ? Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(
              Icons.history,
              size: 75,
              color: Colors.white30,
            ),

            const SizedBox(height: 15),

            const Text(
              'No Weather History',
              style: TextStyle(
                color: Colors.white,
                fontSize: 19,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 8),

            const Text(
              'Your checked weather records will appear here.',
              textAlign: TextAlign.center,
              style: TextStyle(
                color: Colors.white54,
              ),
            ),

            const SizedBox(height: 18),

            ElevatedButton.icon(
              onPressed: loadHistory,
              icon: const Icon(Icons.refresh),
              label: const Text('Refresh'),
            ),
          ],
        ),
      )
          : RefreshIndicator(
        onRefresh: loadHistory,
        color: const Color(0xFF43B7FF),

        child: ListView(
          padding: const EdgeInsets.all(18),

          children: [
            Text(
              '${_history.length} saved weather records',
              style: const TextStyle(
                color: Colors.white60,
                fontSize: 13,
              ),
            ),

            const SizedBox(height: 16),

            ..._history.map(buildHistoryCard),
          ],
        ),
      ),
    );
  }
}
