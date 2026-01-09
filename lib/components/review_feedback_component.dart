import 'package:flutter/material.dart';

class ReviewFeedbackComponent extends StatelessWidget {
  const ReviewFeedbackComponent({super.key});

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final isTablet = constraints.maxWidth >= 800;

        return SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _header(context),
              const SizedBox(height: 16),
              _statsCards(),
              const SizedBox(height: 16),

              /// Tablet → side by side with equal height
              /// Mobile → stacked
              isTablet
                  ? IntrinsicHeight(
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          Expanded(
                            flex: 1,
                            child: _ratingBreakdown(stretch: true),
                          ),
                          const SizedBox(width: 16),
                          Expanded(
                            flex: 2,
                            child: _reviewsList(),
                          ),
                        ],
                      ),
                    )
                  : Column(
                      children: [
                        _ratingBreakdown(),
                        const SizedBox(height: 16),
                        _reviewsList(),
                      ],
                    ),
            ],
          ),
        );
      },
    );
  }

  // ================= HEADER =================
  Widget _header(BuildContext context) {
    final isMobile = MediaQuery.of(context).size.width < 600;

    return isMobile
        ? Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                "Reviews & Feedback",
                style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 4),
              const Text(
                "Monitor customer satisfaction and respond to reviews",
                style: TextStyle(color: Colors.grey),
              ),
              const SizedBox(height: 12),
              OutlinedButton.icon(
                onPressed: () {},
                icon: const Icon(Icons.filter_list),
                label: const Text("Filter Reviews"),
              ),
            ],
          )
        : Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: const [
                  Text(
                    "Reviews & Feedback",
                    style:
                        TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
                  ),
                  SizedBox(height: 4),
                  Text(
                    "Monitor customer satisfaction and respond to reviews",
                    style: TextStyle(color: Colors.grey),
                  ),
                ],
              ),
              OutlinedButton.icon(
                onPressed: () {},
                icon: const Icon(Icons.filter_list),
                label: const Text("Filter Reviews"),
              ),
            ],
          );
  }

  // ================= STATS =================
  Widget _statsCards() {
    final stats = [
      ("4.6", "Avg Rating", Icons.star, Colors.amber),
      ("273", "Reviews", Icons.chat_bubble_outline, Colors.brown),
      ("91%", "Response", Icons.thumb_up, Colors.green),
      ("+12", "This Week", Icons.trending_up, Colors.orange),
    ];

    return Wrap(
      spacing: 12,
      runSpacing: 12,
      children: stats.map((s) {
        return ConstrainedBox(
          constraints: const BoxConstraints(minWidth: 150, maxWidth: 200),
          child: Card(
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Row(
                children: [
                  CircleAvatar(
                    backgroundColor: s.$4.withOpacity(0.15),
                    child: Icon(s.$3, color: s.$4),
                  ),
                  const SizedBox(width: 12),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        s.$1,
                        style: const TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      Text(
                        s.$2,
                        style: const TextStyle(color: Colors.grey),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        );
      }).toList(),
    );
  }

  // ================= RATING BREAKDOWN =================
  Widget _ratingBreakdown({bool stretch = false}) {
    final ratings = {
      5: 186,
      4: 62,
      3: 18,
      2: 4,
      1: 3,
    };

    return SizedBox(
      height: stretch ? double.infinity : null,
      child: Card(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
        ),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                "Rating Breakdown",
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 12),
              const Text(
                "4.6",
                style: TextStyle(fontSize: 36, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 4),
              const Text(
                "Based on 273 reviews",
                style: TextStyle(color: Colors.grey),
              ),
              const SizedBox(height: 16),
              ...ratings.entries.map(
                (e) => Padding(
                  padding: const EdgeInsets.symmetric(vertical: 6),
                  child: Row(
                    children: [
                      Text("${e.key} ★"),
                      const SizedBox(width: 8),
                      Expanded(
                        child: LinearProgressIndicator(
                          value: e.value / 273,
                          minHeight: 8,
                          backgroundColor: Colors.grey.shade200,
                          color: Colors.brown,
                        ),
                      ),
                      const SizedBox(width: 8),
                      Text("${e.value}"),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // ================= REVIEWS =================
  Widget _reviewsList() {
    return Column(
      children: const [
        ReviewCard(
          initials: "SJ",
          name: "Sarah Johnson",
          service: "Swedish Massage",
          rating: 5,
          date: "1/6/2024",
          text:
              "Absolutely amazing experience! Maria was incredibly professional and the massage was exactly what I needed.",
          ownerReply:
              "Thank you so much for your kind words, Sarah! We're thrilled you enjoyed your experience.",
        ),
        ReviewCard(
          initials: "MC",
          name: "Michael Chen",
          service: "Deep Tissue Massage",
          rating: 5,
          date: "1/5/2024",
          text:
              "James did an excellent job working on my tight shoulders. Very knowledgeable about muscle tension.",
          showReplyButton: true,
        ),
        ReviewCard(
          initials: "ED",
          name: "Emily Davis",
          service: "Facial Treatment",
          rating: 4,
          date: "1/4/2024",
          text:
              "Great facial, my skin feels amazing! Only wish the room was warmer.",
          ownerReply:
              "Thank you for your feedback, Emily! We'll ensure better comfort next time.",
        ),
      ],
    );
  }
}

// ================= SINGLE REVIEW CARD =================
class ReviewCard extends StatelessWidget {
  final String initials;
  final String name;
  final String service;
  final int rating;
  final String date;
  final String text;
  final String? ownerReply;
  final bool showReplyButton;

  const ReviewCard({
    super.key,
    required this.initials,
    required this.name,
    required this.service,
    required this.rating,
    required this.date,
    required this.text,
    this.ownerReply,
    this.showReplyButton = false,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 16),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
      ),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            CircleAvatar(child: Text(initials)),
            const SizedBox(width: 12),

            /// RIGHT CONTENT — overflow safe
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // NAME
                  Text(
                    name,
                    style: const TextStyle(fontWeight: FontWeight.bold),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),

                  const SizedBox(height: 4),

                  // SERVICE TAG
                  Wrap(
                    spacing: 6,
                    runSpacing: 6,
                    children: [
                      Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 8, vertical: 4),
                        decoration: BoxDecoration(
                          color: Colors.brown.shade100,
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Text(
                          service,
                          style: const TextStyle(fontSize: 12),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 4),

                  // STARS
                  Wrap(
                    spacing: 2,
                    children: List.generate(
                      5,
                      (i) => Icon(
                        Icons.star,
                        size: 16,
                        color: i < rating ? Colors.amber : Colors.grey,
                      ),
                    ),
                  ),

                  const SizedBox(height: 8),
                  Text(text),

                  if (ownerReply != null) ...[
                    const SizedBox(height: 12),
                    Container(
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: Colors.brown.shade50,
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Text(ownerReply!),
                    ),
                  ],

                  if (showReplyButton)
                    TextButton.icon(
                      onPressed: () {},
                      icon: const Icon(Icons.reply),
                      label: const Text("Reply"),
                    ),
                ],
              ),
            ),

            const Icon(Icons.more_vert),
          ],
        ),
      ),
    );
  }
}
