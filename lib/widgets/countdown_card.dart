import 'dart:async';

import 'package:flutter/material.dart';
import '../models/event.dart';
import '../utils/date_utils.dart';

class CountdownCard extends StatefulWidget {
  final Event event;
  final VoidCallback onDelete;

  const CountdownCard({
    super.key,
    required this.event,
    required this.onDelete,
  });

  @override
  State<CountdownCard> createState() => _CountdownCardState();
}

class _CountdownCardState extends State<CountdownCard> {
  late Duration _remainingTime;

  @override
  void initState() {
    super.initState();
    _remainingTime = widget.event.targetDate.difference(DateTime.now());
    // Mettre à jour toutes les secondes
    Timer.periodic(const Duration(seconds: 1), (timer) {
      if (mounted) {
        setState(() {
          _remainingTime = widget.event.targetDate.difference(DateTime.now());
        });
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final days = _remainingTime.inDays;
    final hours = _remainingTime.inHours.remainder(24);
    final minutes = _remainingTime.inMinutes.remainder(60);
    final seconds = _remainingTime.inSeconds.remainder(60);

    return Card(
      color: widget.event.color.withOpacity(0.1),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  widget.event.title,
                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                IconButton(
                  icon: const Icon(Icons.delete, color: Colors.red),
                  onPressed: widget.onDelete,
                ),
              ],
            ),
            if (widget.event.description != null)
              Padding(
                padding: const EdgeInsets.only(bottom: 8),
                child: Text(widget.event.description!),
              ),
            Text(
              'Le ${formatDate(widget.event.targetDate)}',
              style: TextStyle(color: Colors.grey[600]),
            ),
            const SizedBox(height: 16),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                _TimeUnit(value: days, label: 'Jours'),
                _TimeUnit(value: hours, label: 'Heures'),
                _TimeUnit(value: minutes, label: 'Minutes'),
                _TimeUnit(value: seconds, label: 'Secondes'),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _TimeUnit extends StatelessWidget {
  final int value;
  final String label;

  const _TimeUnit({required this.value, required this.label});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Container(
          padding: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            color: Colors.blue,
            borderRadius: BorderRadius.circular(8),
          ),
          child: Text(
            value.toString().padLeft(2, '0'),
            style: const TextStyle(
              color: Colors.white,
              fontSize: 16,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
        const SizedBox(height: 4),
        Text(
          label,
          style: const TextStyle(fontSize: 12),
        ),
      ],
    );
  }
}