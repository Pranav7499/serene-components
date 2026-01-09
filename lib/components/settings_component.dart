import 'package:flutter/material.dart';

class SettingsComponent extends StatelessWidget {
  const SettingsComponent({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _header(),
          const SizedBox(height: 16),

          _salonProfile(),
          const SizedBox(height: 24),

          _workingHours(),
          const SizedBox(height: 24),

          LayoutBuilder(
            builder: (context, constraints) {
              final isTablet = constraints.maxWidth > 800;
              return isTablet
                  ? Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Expanded(child: _paymentSettings()),
                        const SizedBox(width: 16),
                        Expanded(child: _userRoles()),
                      ],
                    )
                  : Column(
                      children: [
                        _paymentSettings(),
                        const SizedBox(height: 16),
                        _userRoles(),
                      ],
                    );
            },
          ),
          const SizedBox(height: 24),

          _branchManagement(),
        ],
      ),
    );
  }

  // ================= HEADER =================
  Widget _header() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: const [
        Text(
          "Settings",
          style: TextStyle(fontSize: 26, fontWeight: FontWeight.bold),
        ),
        SizedBox(height: 4),
        Text(
          "Configure your spa's preferences and business settings",
          style: TextStyle(color: Colors.grey),
        ),
      ],
    );
  }

  // ================= SALON PROFILE =================
  Widget _salonProfile() {
  return _card(
    title: "Salon Profile",
    subtitle: "Basic information about your spa business",
    child: Column(
      children: [
        _twoFieldRow(
          left: _input("Business Name", "Serenity Spa & Wellness"),
          right: _input(
            "Business Email",
            "hello@serenityspa.com",
            icon: Icons.email,
          ),
        ),
        const SizedBox(height: 16),
        _twoFieldRow(
          left: _input(
            "Phone Number",
            "+1 555-0100",
            icon: Icons.phone,
          ),
          right: _input(
            "Website",
            "www.serenityspa.com",
            icon: Icons.language,
          ),
        ),
        const SizedBox(height: 16),
        _input(
          "Address",
          "123 Main Street, Suite 100, New York, NY 10001",
          icon: Icons.location_on,
        ),

        const SizedBox(height: 24),

        /// ✅ SAVE BUTTON — BOTTOM RIGHT
        Align(
          alignment: Alignment.centerRight,
          child: ElevatedButton.icon(
            onPressed: () {},
            icon: const Icon(Icons.save, color: Colors.white),
            label: const Text("Save Changes"),
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFFE0B84C),
              foregroundColor: Colors.white,
              padding: const EdgeInsets.symmetric(
                horizontal: 22,
                vertical: 14,
              ),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(14),
              ),
            ),
          ),
        ),
      ],
    ),
  );
}

  // ================= WORKING HOURS =================
  Widget _workingHours() {
    return _card(
      title: "Working Hours",
      subtitle: "Set your spa's operating hours",
      child: Column(
        children: const [
          DayRow(day: "Monday"),
          DayRow(day: "Tuesday"),
          DayRow(day: "Wednesday"),
          DayRow(day: "Thursday", end: "21:00"),
          DayRow(day: "Friday", end: "21:00"),
          DayRow(day: "Saturday", start: "10:00", end: "18:00"),
          DayRow(
              day: "Sunday",
              start: "10:00",
              end: "16:00",
              enabled: false),
        ],
      ),
    );
  }

  // ================= PAYMENT SETTINGS =================
  Widget _paymentSettings() {
    return _card(
      title: "Payment Settings",
      subtitle: "Configure payment methods and taxes",
      child: Column(
        children: [
          const ToggleRow(
              title: "Accept Credit Cards",
              subtitle: "Visa, Mastercard, Amex"),
          const Divider(),
          const ToggleRow(
              title: "Accept Cash", subtitle: "Cash payments"),
          const Divider(),
          const ToggleRow(
              title: "Digital Wallets",
              subtitle: "Apple Pay, Google Pay"),
          const SizedBox(height: 16),
          _input("Sales Tax Rate (%)", "8.875"),
        ],
      ),
    );
  }

  // ================= USER ROLES =================
  Widget _userRoles() {
    return _card(
      title: "User Roles",
      subtitle: "Manage access levels for your team",
      child: Column(
        children: const [
          RoleTile(role: "Owner", count: 1, desc: "Full access to all features"),
          RoleTile(
              role: "Manager",
              count: 2,
              desc: "Manage staff, appointments, inventory"),
          RoleTile(
              role: "Therapist",
              count: 8,
              desc: "View appointments, update status"),
          RoleTile(
              role: "Receptionist",
              count: 3,
              desc: "Manage appointments, view clients"),
        ],
      ),
    );
  }

  // ================= BRANCH MANAGEMENT =================
  Widget _branchManagement() {
    return _card(
      title: "Branch Management",
      subtitle: "Manage your spa locations",
      trailing: ElevatedButton.icon(
        onPressed: () {},
        icon: const Icon(Icons.add),
        label: const Text("Add Branch"),
        style: ElevatedButton.styleFrom(
          backgroundColor: const Color(0xFFE0B84C),
          foregroundColor: Colors.white,
          shape:
              RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
        ),
      ),
      child: Wrap(
        spacing: 16,
        runSpacing: 16,
        children: const [
          BranchCard(
              name: "Downtown Spa",
              status: "Active",
              address: "123 Main Street, Suite 100",
              phone: "+1 555-0100"),
          BranchCard(
              name: "Westside Wellness",
              status: "Active",
              address: "456 Oak Avenue",
              phone: "+1 555-0200"),
          BranchCard(
              name: "Harbor View Spa",
              status: "Inactive",
              address: "789 Beach Boulevard",
              phone: "+1 555-0300"),
        ],
      ),
    );
  }

  // ================= COMMON HELPERS =================
  Widget _card(
      {required String title,
      required String subtitle,
      required Widget child,
      Widget? trailing}) {
    return Card(
      color: Colors.white,
      elevation: 1,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
      ),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(title,
                          style: const TextStyle(
                              fontSize: 18, fontWeight: FontWeight.bold)),
                      const SizedBox(height: 4),
                      Text(subtitle,
                          style: const TextStyle(color: Colors.grey)),
                    ],
                  ),
                ),
                if (trailing != null) trailing,
              ],
            ),
            const SizedBox(height: 16),
            child,
          ],
        ),
      ),
    );
  }

  Widget _input(String label, String value, {IconData? icon}) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label),
        const SizedBox(height: 6),
        TextField(
          controller: TextEditingController(text: value),
          decoration: InputDecoration(
            prefixIcon:
                icon != null ? Icon(icon, color: Colors.brown) : null,
            filled: true,
            fillColor: const Color(0xFFF9F6F2),
            contentPadding:
                const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(14),
              borderSide: BorderSide.none,
            ),
          ),
        ),
      ],
    );
  }

  Widget _twoFieldRow({required Widget left, required Widget right}) {
    return LayoutBuilder(
      builder: (context, constraints) {
        return constraints.maxWidth > 600
            ? Row(
                children: [
                  Expanded(child: left),
                  const SizedBox(width: 16),
                  Expanded(child: right),
                ],
              )
            : Column(
                children: [
                  left,
                  const SizedBox(height: 16),
                  right,
                ],
              );
      },
    );
  }
}

// ================= SUPPORT WIDGETS =================

class DayRow extends StatefulWidget {
  final String day;
  final String start;
  final String end;
  final bool enabled;

  const DayRow(
      {super.key,
      required this.day,
      this.start = "09:00",
      this.end = "20:00",
      this.enabled = true});

  @override
  State<DayRow> createState() => _DayRowState();
}

class _DayRowState extends State<DayRow> {
  late bool enabled;

  @override
  void initState() {
    enabled = widget.enabled;
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Row(
          children: [
            Switch(
                value: enabled,
                onChanged: (v) => setState(() => enabled = v)),
            Text(widget.day),
            const Spacer(),
            _time(widget.start),
            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 8),
              child: Text("to"),
            ),
            _time(widget.end),
          ],
        ),
      ),
    );
  }

  Widget _time(String value) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      decoration: BoxDecoration(
        color: const Color(0xFFF9F6F2),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        children: [
          Text(value),
          const SizedBox(width: 6),
          const Icon(Icons.access_time, size: 16),
        ],
      ),
    );
  }
}

class ToggleRow extends StatefulWidget {
  final String title;
  final String subtitle;

  const ToggleRow({super.key, required this.title, required this.subtitle});

  @override
  State<ToggleRow> createState() => _ToggleRowState();
}

class _ToggleRowState extends State<ToggleRow> {
  bool enabled = false;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(widget.title,
                  style: const TextStyle(fontWeight: FontWeight.w600)),
              const SizedBox(height: 4),
              Text(widget.subtitle,
                  style: const TextStyle(color: Colors.grey)),
            ],
          ),
        ),
        Switch(value: enabled, onChanged: (v) => setState(() => enabled = v)),
      ],
    );
  }
}

class RoleTile extends StatelessWidget {
  final String role;
  final int count;
  final String desc;

  const RoleTile(
      {super.key,
      required this.role,
      required this.count,
      required this.desc});

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      child: ListTile(
        title: Row(
          children: [
            Text(role),
            const SizedBox(width: 8),
            CircleAvatar(
              radius: 12,
              backgroundColor: const Color(0xFFE0B84C),
              child: Text("$count",
                  style:
                      const TextStyle(fontSize: 12, color: Colors.white)),
            ),
          ],
        ),
        subtitle: Text(desc),
        trailing: TextButton(onPressed: () {}, child: const Text("Edit")),
      ),
    );
  }
}

class BranchCard extends StatelessWidget {
  final String name;
  final String status;
  final String address;
  final String phone;

  const BranchCard(
      {super.key,
      required this.name,
      required this.status,
      required this.address,
      required this.phone});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 280,
      child: Card(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Expanded(
                      child: Text(name,
                          style: const TextStyle(
                              fontWeight: FontWeight.bold))),
                  Container(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 8, vertical: 4),
                    decoration: BoxDecoration(
                      color: status == "Active"
                          ? Colors.green.shade100
                          : Colors.grey.shade300,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Text(status,
                        style: const TextStyle(fontSize: 12)),
                  ),
                ],
              ),
              const SizedBox(height: 8),
              Text(address),
              Text(phone),
              const SizedBox(height: 12),
              Row(
                children: [
                  Expanded(
                    child: OutlinedButton(
                      onPressed: () {},
                      child: const Text("Edit"),
                    ),
                  ),
                  const SizedBox(width: 8),
                  TextButton(
                    onPressed: () {},
                    child: const Text("View"),
                  ),
                ],
              )
            ],
          ),
        ),
      ),
    );
  }
}
