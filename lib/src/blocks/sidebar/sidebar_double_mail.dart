import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../theme/app_colors.dart';

/// Sidebar - 04: Double-Sided Mail
///
/// A double sidebar design consisting of a left primary navigation strip (120px)
/// and a right secondary list panel (240px) displaying filterable content items.
///
/// Web source: blocks.so/sidebar-04
class SidebarDoubleMail extends StatefulWidget {
  const SidebarDoubleMail({super.key, this.onMailSelected});

  final ValueChanged<Map<String, String>>? onMailSelected;

  @override
  State<SidebarDoubleMail> createState() => _Sidebar04State();
}

class _Sidebar04State extends State<SidebarDoubleMail> {
  final TextEditingController _searchController = TextEditingController();

  String _activeCategory = 'Inbox';
  Map<String, String>? _selectedMail;
  String _searchQuery = '';

  static const _navMain = [
    {'title': 'Inbox', 'icon': Icons.mail_outline_rounded, 'badge': '12'},
    {'title': 'Starred', 'icon': Icons.star_border_rounded},
    {'title': 'Important', 'icon': Icons.label_important_outline_rounded},
    {'title': 'Scheduled', 'icon': Icons.watch_later_outlined},
    {'title': 'Archive', 'icon': Icons.archive_outlined},
  ];

  static const _labels = [
    {'title': 'Personal', 'color': Color(0xFF4ADE80)},
    {'title': 'Work', 'color': Color(0xFF60A5FA)},
    {'title': 'Travel', 'color': Color(0xFFFBBF24)},
    {'title': 'Receipts', 'color': Color(0xFFC084FC)},
  ];

  static final List<Map<String, String>> _mails = [
    {
      'name': 'Nora Patel',
      'email': 'nora@acme.co',
      'subject': 'Welcome to Acme Mail',
      'date': '08:15 AM',
      'teaser': "Hi there — here's a quick tour of your new inbox.\nPin, label, and schedule messages to stay organized.",
    },
    {
      'name': 'Stripe',
      'email': 'no-reply@stripe.com',
      'subject': 'Your payout has arrived',
      'date': 'Yesterday',
      'teaser': 'A payout of \$3,245.90 was sent to your bank account.\nView details in your dashboard.',
    },
    {
      'name': 'GitHub',
      'email': 'noreply@github.com',
      'subject': 'New activity on acme/app',
      'date': 'Tue',
      'teaser': '3 pull requests need your review. CI passed on main.\nClick to open the review queue.',
    },
    {
      'name': 'Ava Chen',
      'email': 'ava.chen@example.com',
      'subject': 'Agenda for Friday standup',
      'date': 'Mon',
      'teaser': "Let's cover onboarding, billing bugs, and Q4 goals.\nReply with anything you want to add.",
    },
    {
      'name': 'Figma',
      'email': 'updates@figma.com',
      'subject': "What's new in Figma",
      'date': 'Sep 12',
      'teaser': 'Variables, auto layout improvements, and dev mode updates.\nWatch the recap to learn more.',
    },
    {
      'name': 'Linear',
      'email': 'bot@linear.app',
      'subject': '[ACME-432] Edit modal broken',
      'date': 'Sep 11',
      'teaser': 'Issue created by Wendy. Repro steps included.\nSeverity: high, priority: P1.',
    },
    {
      'name': 'Airbnb',
      'email': 'booking@airbnb.com',
      'subject': 'Your trip to Kyoto',
      'date': 'Sep 10',
      'teaser': 'Get ready for your stay. Check-in details and local recommendations inside.',
    },
    {
      'name': 'Notion',
      'email': 'team@notion.so',
      'subject': 'Weekly team recap',
      'date': 'Sep 09',
      'teaser': 'Marketing shipped pricing page revamp. Eng closed 14 issues.\nSee full notes in the doc.',
    },
  ];

  List<Map<String, String>> _filteredMails = _mails;

  @override
  void initState() {
    super.initState();
    _searchController.addListener(_onSearchChanged);
  }

  @override
  void dispose() {
    _searchController.removeListener(_onSearchChanged);
    _searchController.dispose();
    super.dispose();
  }

  void _onSearchChanged() {
    final query = _searchController.text.trim().toLowerCase();
    setState(() {
      _searchQuery = query;
      if (query.isEmpty) {
        _filteredMails = _mails;
      } else {
        _filteredMails = _mails.where((m) {
          final fields = [m['name'], m['email'], m['subject'], m['teaser']].join(' ').toLowerCase();
          return fields.contains(query);
        }).toList();
      }
    });
  }

  void _selectCategory(String cat) {
    setState(() {
      _activeCategory = cat;
      // Shuffle files to simulate category filtering
      _filteredMails = List.from(_mails)..shuffle();
      if (_searchQuery.isNotEmpty) {
        _filteredMails = _filteredMails.where((m) {
          final fields = [m['name'], m['email'], m['subject'], m['teaser']].join(' ').toLowerCase();
          return fields.contains(_searchQuery);
        }).toList();
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final bg = isDark ? AppColors.cardDark : AppColors.cardLight;
    final borderColor = isDark ? AppColors.borderDark : AppColors.borderLight;
    final fgColor = isDark ? AppColors.foregroundDark : AppColors.foregroundLight;
    final mutedColor = isDark ? AppColors.mutedForegroundDark : AppColors.mutedForegroundLight;
    final activeBg = isDark ? AppColors.mutedDark : AppColors.mutedLight;

    return Row(
      children: [
        // ── Left Sidebar (120px primary column) ────────────
        Container(
          width: 120,
          decoration: BoxDecoration(
            color: bg,
            border: Border(right: BorderSide(color: borderColor)),
          ),
          child: Column(
            children: [
              // Header logo area
              Padding(
                padding: const EdgeInsets.all(12),
                child: Row(
                  children: [
                    Container(
                      width: 24,
                      height: 24,
                      decoration: BoxDecoration(color: fgColor, borderRadius: BorderRadius.circular(4)),
                      child: Icon(
                        Icons.rocket_launch_rounded,
                        size: 14,
                        color: isDark ? AppColors.backgroundDark : AppColors.backgroundLight,
                      ),
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: Text(
                        'Acme',
                        style: GoogleFonts.inter(fontSize: 12, fontWeight: FontWeight.bold, color: fgColor),
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                  ],
                ),
              ),

              // Navigation Main Items
              Expanded(
                child: ListView(
                  padding: const EdgeInsets.symmetric(horizontal: 6),
                  children: [
                    ..._navMain.map((item) {
                      final title = item['title'] as String;
                      final icon = item['icon'] as IconData;
                      final badge = item['badge'] as String?;
                      final isActive = _activeCategory == title;

                      return Padding(
                        padding: const EdgeInsets.symmetric(vertical: 2),
                        child: InkWell(
                          onTap: () => _selectCategory(title),
                          borderRadius: BorderRadius.circular(6),
                          child: Container(
                            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 6),
                            decoration: BoxDecoration(
                              color: isActive ? activeBg : Colors.transparent,
                              borderRadius: BorderRadius.circular(6),
                            ),
                            child: Row(
                              children: [
                                Icon(icon, size: 16, color: isActive ? fgColor : mutedColor),
                                const SizedBox(width: 8),
                                Expanded(
                                  child: Text(
                                    title,
                                    style: GoogleFonts.inter(
                                      fontSize: 12,
                                      color: fgColor,
                                      fontWeight: isActive ? FontWeight.w500 : FontWeight.normal,
                                    ),
                                    overflow: TextOverflow.ellipsis,
                                  ),
                                ),
                                if (badge != null)
                                  Container(
                                    padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 1),
                                    decoration: BoxDecoration(
                                      color: isDark ? AppColors.mutedDark : AppColors.mutedLight,
                                      borderRadius: BorderRadius.circular(4),
                                    ),
                                    child: Text(
                                      badge,
                                      style: GoogleFonts.inter(fontSize: 9, color: fgColor),
                                    ),
                                  ),
                              ],
                            ),
                          ),
                        ),
                      );
                    }),

                    const SizedBox(height: 16),

                    // Labels header
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                      child: Text(
                        'Labels',
                        style: GoogleFonts.inter(fontSize: 10, fontWeight: FontWeight.w600, color: mutedColor),
                      ),
                    ),

                    ..._labels.map((label) {
                      final title = label['title'] as String;
                      final color = label['color'] as Color;

                      return Padding(
                        padding: const EdgeInsets.symmetric(vertical: 1),
                        child: InkWell(
                          onTap: () {},
                          borderRadius: BorderRadius.circular(6),
                          child: Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 6),
                            child: Row(
                              children: [
                                Container(
                                  width: 8,
                                  height: 8,
                                  decoration: BoxDecoration(color: color, borderRadius: BorderRadius.circular(2)),
                                ),
                                const SizedBox(width: 8),
                                Expanded(
                                  child: Text(
                                    title,
                                    style: GoogleFonts.inter(fontSize: 12, color: fgColor),
                                    overflow: TextOverflow.ellipsis,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      );
                    }),
                  ],
                ),
              ),

              // User Footer info
              Container(
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  border: Border(top: BorderSide(color: borderColor)),
                ),
                child: Row(
                  children: [
                    CircleAvatar(
                      radius: 12,
                      backgroundImage: const NetworkImage('https://images.unsplash.com/photo-1534528741775-53994a69daeb?w=80&fit=crop&q=80'),
                      backgroundColor: Colors.transparent,
                    ),
                    const SizedBox(width: 6),
                    Expanded(
                      child: Text(
                        'ephraim',
                        style: GoogleFonts.inter(fontSize: 11, fontWeight: FontWeight.w500, color: fgColor),
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),

        // ── Right Sidebar (240px email card items) ─────────
        Container(
          width: 240,
          decoration: BoxDecoration(
            color: bg,
            border: Border(right: BorderSide(color: borderColor)),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Header Category Title and search Input
              Padding(
                padding: const EdgeInsets.all(12),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      _activeCategory,
                      style: GoogleFonts.inter(fontSize: 15, fontWeight: FontWeight.w600, color: fgColor),
                    ),
                    const SizedBox(height: 10),
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                      decoration: BoxDecoration(
                        color: isDark ? AppColors.mutedDark.withValues(alpha: 0.3) : AppColors.mutedLight.withValues(alpha: 0.5),
                        border: Border.all(color: borderColor),
                        borderRadius: BorderRadius.circular(AppColors.radiusMd),
                      ),
                      child: Row(
                        children: [
                          Icon(Icons.search_rounded, size: 14, color: mutedColor),
                          const SizedBox(width: 6),
                          Expanded(
                            child: TextField(
                              controller: _searchController,
                              style: GoogleFonts.inter(fontSize: 12, color: fgColor),
                              decoration: InputDecoration(
                                hintText: 'Type to search...',
                                hintStyle: GoogleFonts.inter(color: mutedColor, fontSize: 12),
                                border: InputBorder.none,
                                isDense: true,
                                contentPadding: EdgeInsets.zero,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              const Divider(height: 1),

              // Filtered list of emails
              Expanded(
                child: _filteredMails.isEmpty
                    ? Center(
                        child: Text(
                          'No results',
                          style: GoogleFonts.inter(fontSize: 13, color: mutedColor),
                        ),
                      )
                    : ListView.separated(
                        itemCount: _filteredMails.length,
                        separatorBuilder: (context, idx) => const Divider(height: 1),
                        itemBuilder: (context, idx) {
                          final mail = _filteredMails[idx];
                          final isSelected = _selectedMail == mail;

                          return InkWell(
                            onTap: () {
                              setState(() {
                                _selectedMail = mail;
                              });
                              widget.onMailSelected?.call(mail);
                            },
                            child: Container(
                              color: isSelected ? activeBg : Colors.transparent,
                              padding: const EdgeInsets.all(12),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Row(
                                    children: [
                                      Expanded(
                                        child: Text(
                                          mail['name']!,
                                          style: GoogleFonts.inter(fontSize: 12, color: fgColor),
                                          overflow: TextOverflow.ellipsis,
                                        ),
                                      ),
                                      Text(
                                        mail['date']!,
                                        style: GoogleFonts.inter(fontSize: 10, color: mutedColor),
                                      ),
                                    ],
                                  ),
                                  const SizedBox(height: 4),
                                  Text(
                                    mail['subject']!,
                                    style: GoogleFonts.inter(fontSize: 12, fontWeight: FontWeight.w600, color: fgColor),
                                    overflow: TextOverflow.ellipsis,
                                  ),
                                  const SizedBox(height: 4),
                                  Text(
                                    mail['teaser']!,
                                    style: GoogleFonts.inter(fontSize: 11, color: mutedColor, height: 1.4),
                                    maxLines: 2,
                                    overflow: TextOverflow.ellipsis,
                                  ),
                                ],
                              ),
                            ),
                          );
                        },
                      ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
