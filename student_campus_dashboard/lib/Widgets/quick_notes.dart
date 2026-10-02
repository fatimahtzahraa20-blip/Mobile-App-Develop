import 'package:flutter/material.dart';

class QuickNotes extends StatefulWidget {
  const QuickNotes({
    super.key,
    required this.focusNode,
  });

  final FocusNode focusNode;

  @override
  State<QuickNotes> createState() => _QuickNotesState();
}

class _QuickNotesState extends State<QuickNotes> {
  final TextEditingController noteController = TextEditingController();

  void _submitNote() {
    final String note = noteController.text.trim();

    ScaffoldMessenger.of(context).hideCurrentSnackBar();

    if (note.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text(
            'Please enter a note first.',
          ),
          behavior: SnackBarBehavior.floating,
        ),
      );
      return;
    }

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Row(
          children: [
            const Icon(
              Icons.check_circle_outline_rounded,
              color: Colors.white,
            ),
            const SizedBox(width: 10),
            Expanded(
              child: Text(
                'Note submitted: $note',
              ),
            ),
          ],
        ),
        behavior: SnackBarBehavior.floating,
      ),
    );

    noteController.clear();
    widget.focusNode.unfocus();
  }

  @override
  void dispose() {
    noteController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(
              alpha: 0.05,
            ),
            blurRadius: 15,
            offset: const Offset(0, 5),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // =========================
          // SECTION HEADER
          // =========================
          Row(
            children: [
              Container(
                width: 46,
                height: 46,
                decoration: BoxDecoration(
                  color: Colors.indigo.withValues(
                    alpha: 0.10,
                  ),
                  borderRadius: BorderRadius.circular(13),
                ),
                child: const Icon(
                  Icons.edit_note_rounded,
                  color: Colors.indigo,
                ),
              ),

              const SizedBox(width: 12),

              const Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Quick Notes',
                      style: TextStyle(
                        fontSize: 21,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    SizedBox(height: 2),
                    Text(
                      'Write down something important',
                      style: TextStyle(
                        color: Colors.grey,
                        fontSize: 13,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),

          const SizedBox(height: 20),

          // =========================
          // NOTE INPUT LABEL
          // =========================
          const Text(
            'Your Note',
            style: TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w600,
            ),
          ),

          const SizedBox(height: 8),

          // =========================
          // TEXT FIELD
          // =========================
          TextField(
            controller: noteController,
            focusNode: widget.focusNode,
            maxLines: 4,
            textInputAction: TextInputAction.newline,
            decoration: InputDecoration(
              hintText: 'Write your note here...',
              hintStyle: const TextStyle(
                color: Colors.grey,
              ),
              prefixIcon: const Padding(
                padding: EdgeInsets.only(
                  bottom: 70,
                ),
                child: Icon(
                  Icons.notes_rounded,
                  color: Colors.indigo,
                ),
              ),
              filled: true,
              fillColor: const Color(0xFFF8F9FC),
              contentPadding: const EdgeInsets.all(16),
              enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(14),
                borderSide: BorderSide(
                  color: Colors.grey.withValues(
                    alpha: 0.20,
                  ),
                ),
              ),
              focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(14),
                borderSide: const BorderSide(
                  color: Colors.indigo,
                  width: 1.8,
                ),
              ),
            ),
          ),

          const SizedBox(height: 16),

          // =========================
          // SUBMIT BUTTON
          // =========================
          SizedBox(
            width: double.infinity,
            child: ElevatedButton.icon(
              onPressed: _submitNote,
              icon: const Icon(
                Icons.send_rounded,
              ),
              label: const Text(
                'Submit Note',
                style: TextStyle(
                  fontSize: 15,
                  fontWeight: FontWeight.bold,
                ),
              ),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.indigo,
                foregroundColor: Colors.white,
                elevation: 0,
                padding: const EdgeInsets.symmetric(
                  vertical: 15,
                ),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(14),
                ),
              ),
            ),
          ),

          const SizedBox(height: 10),

          const Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                Icons.info_outline_rounded,
                size: 14,
                color: Colors.grey,
              ),
              SizedBox(width: 5),
              Flexible(
                child: Text(
                  'Notes are for this session only',
                  style: TextStyle(
                    color: Colors.grey,
                    fontSize: 11,
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}