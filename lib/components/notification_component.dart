import 'package:flutter/material.dart';

class NotificationComponent extends StatelessWidget {
  const NotificationComponent({super.key});

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final isTablet = constraints.maxWidth >= 900;

        return SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _header(context),
              const SizedBox(height: 16),

              isTablet
                  ? Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Expanded(flex: 2, child: _notificationsList()),
                        const SizedBox(width: 16),
                        Expanded(flex: 1, child: _settingsPanel()),
                      ],
                    )
                  : Column(
                      children: [
                        _notificationsList(),
                        const SizedBox(height: 16),
                        _settingsPanel(),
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
                "Notifications",
                style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 4),
              const Text(
                "Stay updated on important events and alerts",
                style: TextStyle(color: Colors.grey),
              ),
              const SizedBox(height: 12),
              OutlinedButton.icon(
                onPressed: () {},
                icon: const Icon(Icons.check),
                label: const Text("Mark All as Read"),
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
                    "Notifications",
                    style:
                        TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
                  ),
                  SizedBox(height: 4),
                  Text(
                    "Stay updated on important events and alerts",
                    style: TextStyle(color: Colors.grey),
                  ),
                ],
              ),
              OutlinedButton.icon(
                onPressed: () {},
                icon: const Icon(Icons.check),
                label: const Text("Mark All as Read"),
              ),
            ],
          );
  }

  // ================= NOTIFICATIONS LIST =================
  Widget _notificationsList() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            const Text(
              "Recent Notifications",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(width: 8),
            Container(
              padding:
                  const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
              decoration: BoxDecoration(
                color: Colors.brown.shade200,
                borderRadius: BorderRadius.circular(12),
              ),
              child: const Text(
                "3 new",
                style: TextStyle(fontSize: 12),
              ),
            ),
          ],
        ),
        const SizedBox(height: 12),

        const NotificationCard(
          icon: Icons.calendar_today,
          title: "New Appointment Booked",
          description:
              "Sarah Johnson booked a Swedish Massage for tomorrow at 2 PM with Maria Santos.",
          time: "5 minutes ago",
          showMarkRead: true,
        ),
        const NotificationCard(
          icon: Icons.inventory_2,
          iconBg: Colors.redAccent,
          title: "Low Stock Alert",
          description:
              "Lavender Essential Oil is running low (5 units remaining). Consider reordering.",
          time: "1 hour ago",
          showMarkRead: true,
        ),
        const NotificationCard(
          icon: Icons.person_outline,
          iconBg: Colors.amber,
          title: "Staff Leave Request",
          description:
              "David Kim has requested leave from Dec 28–30. Approval pending.",
          time: "2 hours ago",
          showMarkRead: true,
        ),
        const NotificationCard(
          icon: Icons.trending_up,
          iconBg: Colors.green,
          title: "Daily Summary",
          description:
              "Yesterday's revenue was \$3,240 with 18 appointments. 12% higher than average!",
          time: "8 hours ago",
        ),
        const NotificationCard(
          icon: Icons.calendar_today,
          title: "Appointment Cancelled",
          description:
              "Michael Chen cancelled his appointment for today at 3 PM.",
          time: "Yesterday",
        ),
        const NotificationCard(
          icon: Icons.local_shipping,
          iconBg: Colors.green,
          title: "Order Delivered",
          description:
              "Your order from AromaSupply Co. has been delivered. 12 items received.",
          time: "2 days ago",
        ),
      ],
    );
  }

  // ================= SETTINGS PANEL =================
  Widget _settingsPanel() {
    return Card(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
      ),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: const [
            Row(
              children: [
                Icon(Icons.settings),
                SizedBox(width: 8),
                Text(
                  "Settings",
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
              ],
            ),
            SizedBox(height: 16),
            SettingsToggle(
              title: "Appointment Notifications",
              subtitle:
                  "Get notified about new, cancelled, or rescheduled appointments",
            ),
            SettingsToggle(
              title: "Inventory Alerts",
              subtitle: "Receive alerts when stock levels are low",
            ),
            SettingsToggle(
              title: "Staff Updates",
              subtitle:
                  "Notifications about leave requests and staff changes",
            ),
            SettingsToggle(
              title: "Daily Summary",
              subtitle:
                  "Receive a daily summary of business performance",
            ),
            SettingsToggle(
              title: "New Reviews",
              subtitle:
                  "Get notified when customers leave new reviews",
            ),
          ],
        ),
      ),
    );
  }
}

// ================= SINGLE NOTIFICATION CARD =================
class NotificationCard extends StatelessWidget {
  final IconData icon;
  final Color? iconBg;
  final String title;
  final String description;
  final String time;
  final bool showMarkRead;

  const NotificationCard({
    super.key,
    required this.icon,
    required this.title,
    required this.description,
    required this.time,
    this.iconBg,
    this.showMarkRead = false,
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
        child: Column(
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                CircleAvatar(
                  backgroundColor:
                      (iconBg ?? Colors.brown).withOpacity(0.15),
                  child: Icon(icon, color: iconBg ?? Colors.brown),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Expanded(
                            child: Text(
                              title,
                              style: const TextStyle(
                                  fontWeight: FontWeight.bold),
                              maxLines: 2,
                              overflow: TextOverflow.ellipsis,
                            ),
                          ),
                          const SizedBox(width: 8),
                          Row(
                            children: [
                              const Icon(Icons.access_time,
                                  size: 14, color: Colors.grey),
                              const SizedBox(width: 4),
                              Text(
                                time,
                                style:
                                    const TextStyle(color: Colors.grey),
                              ),
                            ],
                          ),
                        ],
                      ),
                      const SizedBox(height: 8),
                      Text(description),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            Row(
              children: [
                if (showMarkRead)
                  TextButton.icon(
                    onPressed: () {},
                    icon: const Icon(Icons.check),
                    label: const Text("Mark as read"),
                  ),
                const Spacer(),
                TextButton.icon(
                  onPressed: () {},
                  icon: const Icon(Icons.delete, color: Colors.red),
                  label: const Text(
                    "Delete",
                    style: TextStyle(color: Colors.red),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

// ================= SETTINGS TOGGLE =================
class SettingsToggle extends StatefulWidget {
  final String title;
  final String subtitle;

  const SettingsToggle({
    super.key,
    required this.title,
    required this.subtitle,
  });

  @override
  State<SettingsToggle> createState() => _SettingsToggleState();
}

class _SettingsToggleState extends State<SettingsToggle> {
  bool enabled = false;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(widget.title,
                    style:
                        const TextStyle(fontWeight: FontWeight.w600)),
                const SizedBox(height: 4),
                Text(
                  widget.subtitle,
                  style: const TextStyle(color: Colors.grey),
                ),
              ],
            ),
          ),
          Switch(
            value: enabled,
            onChanged: (v) => setState(() => enabled = v),
          ),
        ],
      ),
    );
  }
}
