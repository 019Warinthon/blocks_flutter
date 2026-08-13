import 'package:lux_blocks/features/category/category_screen.dart';
import 'package:lux_blocks/features/home/home_screen.dart';
import 'package:lux_blocks/lux_blocks.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

/// App-level router
final appRouter = GoRouter(
  initialLocation: '/',
  routes: [
    GoRoute(path: '/', builder: (context, state) => const HomeScreen()),

    // ── Dialogs ──────────────────────────────────────────────────
    GoRoute(
      path: '/dialogs',
      builder: (context, state) => CategoryScreen(
        title: 'Dialogs',
        blocks: [
          BlockEntry(
            name: 'DialogConfirmation',
            description: 'Confirmation dialog',
            builder: (_) => _DialogWrapper(
              child: Builder(
                builder: (ctx) => ElevatedButton(
                  onPressed: () => DialogConfirmation.show(ctx),
                  child: const Text('Show DialogConfirmation'),
                ),
              ),
            ),
          ),
          BlockEntry(
            name: 'DialogWarning',
            description: 'Warning icon dialog',
            builder: (_) => _DialogWrapper(
              child: Builder(
                builder: (ctx) => ElevatedButton(
                  onPressed: () => DialogWarning.show(ctx),
                  child: const Text('Show DialogWarning'),
                ),
              ),
            ),
          ),
          BlockEntry(
            name: 'DialogInputField',
            description: 'Input field dialog',
            builder: (_) => _DialogWrapper(
              child: Builder(
                builder: (ctx) => ElevatedButton(
                  onPressed: () => DialogInputField.show(ctx),
                  child: const Text('Show DialogInputField'),
                ),
              ),
            ),
          ),
          BlockEntry(
            name: 'DialogTwoButtons',
            description: 'Two buttons dialog',
            builder: (_) => _DialogWrapper(
              child: Builder(
                builder: (ctx) => ElevatedButton(
                  onPressed: () => DialogTwoButtons.show(ctx),
                  child: const Text('Show DialogTwoButtons'),
                ),
              ),
            ),
          ),
          BlockEntry(
            name: 'DialogPasswordConfirm',
            description: 'Password confirmation',
            builder: (_) => _DialogWrapper(
              child: Builder(
                builder: (ctx) => ElevatedButton(
                  onPressed: () => DialogPasswordConfirm.show(ctx),
                  child: const Text('Show DialogPasswordConfirm'),
                ),
              ),
            ),
          ),
          BlockEntry(
            name: 'DialogPrivacyToggle',
            description: 'Privacy toggle dialog',
            builder: (_) => _DialogWrapper(
              child: Builder(
                builder: (ctx) => ElevatedButton(
                  onPressed: () => DialogPrivacyToggle.show(ctx),
                  child: const Text('Show DialogPrivacyToggle'),
                ),
              ),
            ),
          ),
          BlockEntry(
            name: 'DialogMemberList',
            description: 'Member list dialog',
            builder: (_) => _DialogWrapper(
              child: Builder(
                builder: (ctx) => ElevatedButton(
                  onPressed: () => DialogMemberList.show(ctx),
                  child: const Text('Show DialogMemberList'),
                ),
              ),
            ),
          ),
          BlockEntry(
            name: 'DialogLinkShare',
            description: 'Link share + toggles',
            builder: (_) => _DialogWrapper(
              child: Builder(
                builder: (ctx) => ElevatedButton(
                  onPressed: () => DialogLinkShare.show(ctx),
                  child: const Text('Show DialogLinkShare'),
                ),
              ),
            ),
          ),
          BlockEntry(
            name: 'DialogCalendar',
            description: 'Calendar + time picker',
            builder: (_) => _DialogWrapper(
              child: Builder(
                builder: (ctx) => ElevatedButton(
                  onPressed: () => DialogCalendar.show(ctx),
                  child: const Text('Show DialogCalendar'),
                ),
              ),
            ),
          ),
          BlockEntry(
            name: 'DialogMultiStep',
            description: 'Multi-step wizard',
            builder: (_) => _DialogWrapper(
              child: Builder(
                builder: (ctx) => ElevatedButton(
                  onPressed: () => DialogMultiStep.show(ctx),
                  child: const Text('Show DialogMultiStep'),
                ),
              ),
            ),
          ),
          BlockEntry(
            name: 'DialogAvatarUpload',
            description: 'Avatar upload dialog',
            builder: (_) => _DialogWrapper(
              child: Builder(
                builder: (ctx) => ElevatedButton(
                  onPressed: () => DialogAvatarUpload.show(ctx),
                  child: const Text('Show DialogAvatarUpload'),
                ),
              ),
            ),
          ),
          BlockEntry(
            name: 'DialogNotificationPrefs',
            description: 'Notification preferences',
            builder: (_) => _DialogWrapper(
              child: Builder(
                builder: (ctx) => ElevatedButton(
                  onPressed: () => DialogNotificationPrefs.show(ctx),
                  child: const Text('Show DialogNotificationPrefs'),
                ),
              ),
            ),
          ),
        ],
      ),
    ),

    // ── Login ─────────────────────────────────────────────────────
    GoRoute(
      path: '/login',
      builder: (context, state) => CategoryScreen(
        title: 'Login & Signup',
        blocks: [
          BlockEntry(
            name: 'LoginEmailGoogle',
            description: 'Email + Google',
            isPage: true,
            builder: (_) => const LoginEmailGoogle(),
          ),
          BlockEntry(
            name: 'LoginEmailPasswordGoogle',
            description: 'Email, Password + Google',
            isPage: true,
            builder: (_) => const LoginEmailPasswordGoogle(),
          ),
          BlockEntry(
            name: 'LoginEmailPassword',
            description: 'Email + Password',
            isPage: true,
            builder: (_) => const LoginEmailPassword(),
          ),
          BlockEntry(
            name: 'LoginSocialButtons',
            description: 'Social Buttons',
            isPage: true,
            builder: (_) => const LoginSocialButtons(),
          ),
          BlockEntry(
            name: 'LoginCardSignup',
            description: 'Card Signup Form',
            isPage: true,
            builder: (_) => const LoginCardSignup(),
          ),
          BlockEntry(
            name: 'LoginMagicLink',
            description: 'Magic Link + SSO',
            isPage: true,
            builder: (_) => const LoginMagicLink(),
          ),
          BlockEntry(
            name: 'LoginFullPage',
            description: 'Full Page with Icons',
            isPage: true,
            builder: (_) => const LoginFullPage(),
          ),
          BlockEntry(
            name: 'LoginSSO',
            description: 'SSO',
            isPage: true,
            builder: (_) => const LoginSSO(),
          ),
          BlockEntry(
            name: 'LoginRoleSelection',
            description: 'Signup with Role Selection',
            isPage: true,
            builder: (_) => const LoginRoleSelection(),
          ),
        ],
      ),
    ),

    // ── Stats ─────────────────────────────────────────────────────
    GoRoute(
      path: '/stats',
      builder: (context, state) => CategoryScreen(
        title: 'Stats',
        blocks: [
          BlockEntry(
            name: 'StatsTrending',
            description: 'Stats with Trending',
            builder: (_) => const StatsTrending(),
          ),
          BlockEntry(
            name: 'StatsBorders',
            description: 'Stats with Borders',
            builder: (_) => const StatsBorders(),
          ),
          BlockEntry(
            name: 'StatsCardLayout',
            description: 'Stats with Card Layout',
            builder: (_) => const StatsCardLayout(),
          ),
          BlockEntry(
            name: 'StatsBadges',
            description: 'Stats with Badges',
            builder: (_) => const StatsBadges(),
          ),
          BlockEntry(
            name: 'StatsLinks',
            description: 'Stats with Links',
            builder: (_) => const StatsLinks(),
          ),
          BlockEntry(
            name: 'StatsStatus',
            description: 'Stats with Status',
            builder: (_) => const StatsStatus(),
          ),
          BlockEntry(
            name: 'StatsCircularProgress',
            description: 'Stats with Circular Progress',
            builder: (_) => const StatsCircularProgress(),
          ),
          BlockEntry(
            name: 'StatsCircularLinks',
            description: 'Circular Progress + Links',
            builder: (_) => const StatsCircularLinks(),
          ),
          BlockEntry(
            name: 'StatsProgress',
            description: 'Stats with Progress',
            builder: (_) => const StatsProgress(),
          ),
          BlockEntry(
            name: 'StatsAreaChart',
            description: 'Stats with Area Chart',
            builder: (_) => const StatsAreaChart(),
          ),
          BlockEntry(
            name: 'StatsDashboard',
            description: 'Stats Dashboard',
            builder: (_) => const StatsDashboard(),
          ),
          BlockEntry(
            name: 'StatsUsageDashboard',
            description: 'Usage Dashboard',
            builder: (_) => const StatsUsageDashboard(),
          ),
          BlockEntry(
            name: 'StatsSegmented',
            description: 'Segmented Progress',
            builder: (_) => const StatsSegmented(),
          ),
          BlockEntry(
            name: 'StatsUsageBreakdown',
            description: 'Usage Breakdown',
            builder: (_) => const StatsUsageBreakdown(),
          ),
          BlockEntry(
            name: 'StatsValueBreakdown',
            description: 'Value Breakdown',
            builder: (_) => const StatsValueBreakdown(),
          ),
        ],
      ),
    ),

    // ── Onboarding ────────────────────────────────────────────────
    GoRoute(
      path: '/onboarding',
      builder: (context, state) => CategoryScreen(
        title: 'Onboarding',
        blocks: [
          BlockEntry(
            name: 'OnboardingFlow',
            description: 'Onboarding Flow',
            isPage: true,
            builder: (_) => const OnboardingFlow(),
          ),
          BlockEntry(
            name: 'OnboardingWorkspace',
            description: 'Workspace Setup',
            isPage: true,
            builder: (_) => const OnboardingWorkspace(),
          ),
          BlockEntry(
            name: 'OnboardingSteps',
            description: 'Steps with Progress',
            isPage: true,
            builder: (_) => const OnboardingSteps(),
          ),
          BlockEntry(
            name: 'OnboardingAccordion',
            description: 'Accordion',
            isPage: true,
            builder: (_) => const OnboardingAccordion(),
          ),
          BlockEntry(
            name: 'OnboardingActivityFeed',
            description: 'Activity Feed',
            isPage: true,
            builder: (_) => const OnboardingActivityFeed(),
          ),
          BlockEntry(
            name: 'OnboardingTimeline',
            description: 'Timeline',
            isPage: true,
            builder: (_) => const OnboardingTimeline(),
          ),
          BlockEntry(
            name: 'OnboardingDeployPipeline',
            description: 'Deploy Pipeline',
            isPage: true,
            builder: (_) => const OnboardingDeployPipeline(),
          ),
        ],
      ),
    ),

    // ── Forms ─────────────────────────────────────────────────────
    GoRoute(
      path: '/forms',
      builder: (context, state) => CategoryScreen(
        title: 'Form Layout',
        blocks: [
          BlockEntry(
            name: 'FormWorkspaceFields',
            description: 'Form with Workspace Fields',
            isPage: true,
            builder: (_) => const FormWorkspaceFields(),
          ),
          BlockEntry(
            name: 'FormSideLabels',
            description: 'Form with Side Labels',
            isPage: true,
            builder: (_) => const FormSideLabels(),
          ),
          BlockEntry(
            name: 'FormCheckboxSettings',
            description: 'Form with Checkbox Settings',
            isPage: true,
            builder: (_) => const FormCheckboxSettings(),
          ),
          BlockEntry(
            name: 'FormPackageSelection',
            description: 'Form with Package Selection',
            isPage: true,
            builder: (_) => const FormPackageSelection(),
          ),
          BlockEntry(
            name: 'FormPlanSelection',
            description: 'Form with Plan Selection',
            isPage: true,
            builder: (_) => const FormPlanSelection(),
          ),
        ],
      ),
    ),

    // ── File Upload ───────────────────────────────────────────────
    GoRoute(
      path: '/file-upload',
      builder: (context, state) => CategoryScreen(
        title: 'File Upload',
        blocks: [
          BlockEntry(
            name: 'FileUploadPreview',
            description: 'File Upload with Preview',
            builder: (_) => const FileUploadPreview(),
          ),
          BlockEntry(
            name: 'FileUploadSimple',
            description: 'File Upload Simple',
            builder: (_) => const FileUploadSimple(),
          ),
          BlockEntry(
            name: 'FileUploadMultiDropzone',
            description: 'Multi-File Dropzone',
            builder: (_) => const FileUploadMultiDropzone(),
          ),
          BlockEntry(
            name: 'FileUploadDragDrop',
            description: 'Drag & Drop',
            builder: (_) => const FileUploadDragDrop(),
          ),
          BlockEntry(
            name: 'FileUploadProgress',
            description: 'Upload with Progress',
            builder: (_) => const FileUploadProgress(),
          ),
          BlockEntry(
            name: 'FileUploadStatusSections',
            description: 'Upload with Status Sections',
            builder: (_) => const FileUploadStatusSections(),
          ),
        ],
      ),
    ),

    // ── Tables ───────────────────────────────────────────────────
    GoRoute(
      path: '/tables',
      builder: (context, state) => CategoryScreen(
        title: 'Tables',
        blocks: [
          BlockEntry(
            name: 'TableAccordion',
            description: 'Table with Accordion',
            builder: (_) => const TableAccordion(),
          ),
          BlockEntry(
            name: 'TableActions',
            description: 'Table with Actions',
            builder: (_) => const TableActions(),
          ),
          BlockEntry(
            name: 'TableFilters',
            description: 'Table with Filters',
            builder: (_) => const TableFilters(),
          ),
          BlockEntry(
            name: 'TableGroupedRows',
            description: 'Table with Grouped Rows',
            builder: (_) => const TableGroupedRows(),
          ),
          BlockEntry(
            name: 'TableData',
            description: 'Data Table',
            builder: (_) => const TableData(),
          ),
        ],
      ),
    ),

    // ── AI Chat ───────────────────────────────────────────────────
    GoRoute(
      path: '/ai',
      builder: (context, state) => CategoryScreen(
        title: 'AI Chat',
        blocks: [
          BlockEntry(
            name: 'AiChatVoice',
            description: 'AI Chat with Voice Input',
            builder: (_) => const AiChatVoice(),
          ),
          BlockEntry(
            name: 'AiChatModelSelect',
            description: 'AI Chat with Model Selection',
            builder: (_) => const AiChatModelSelect(),
          ),
          BlockEntry(
            name: 'AiChatCompact',
            description: 'AI Chat Compact Interface',
            builder: (_) => const AiChatCompact(),
          ),
          BlockEntry(
            name: 'AiChatFileAttach',
            description: 'AI Chat with File Attachments',
            builder: (_) => const AiChatFileAttach(),
          ),
          BlockEntry(
            name: 'AiChatElements',
            description: 'AI Elements Chat',
            builder: (_) => const AiChatElements(),
          ),
        ],
      ),
    ),

    // ── Sidebar ───────────────────────────────────────────────────
    GoRoute(
      path: '/sidebar',
      builder: (context, state) => CategoryScreen(
        title: 'Sidebar',
        blocks: [
          BlockEntry(
            name: 'SidebarCollapsible',
            description: 'Collapsible Sections',
            isPage: true,
            builder: (_) => const SidebarCollapsible(),
          ),
          BlockEntry(
            name: 'SidebarDashboardInset',
            description: 'Dashboard Inset',
            isPage: true,
            builder: (_) => const SidebarDashboardInset(),
          ),
          BlockEntry(
            name: 'SidebarDashboardFloat',
            description: 'Dashboard Floating',
            isPage: true,
            builder: (_) => const SidebarDashboardFloat(),
          ),
          BlockEntry(
            name: 'SidebarDoubleMail',
            description: 'Double-Sided Mail',
            isPage: true,
            builder: (_) => const SidebarDoubleMail(),
          ),
          BlockEntry(
            name: 'SidebarDouble',
            description: 'Double-Sided',
            isPage: true,
            builder: (_) => const SidebarDouble(),
          ),
          BlockEntry(
            name: 'SidebarReplacement',
            description: 'Sidebar Replacement',
            isPage: true,
            builder: (_) => const SidebarReplacement(),
          ),
        ],
      ),
    ),

    // ── Grid List ─────────────────────────────────────────────────
    GoRoute(
      path: '/grid-list',
      builder: (context, state) => CategoryScreen(
        title: 'Grid List',
        blocks: [
          BlockEntry(
            name: 'GridListDropdown',
            description: 'Grid List with Dropdown',
            isPage: true,
            builder: (_) => const GridListDropdown(),
          ),
          BlockEntry(
            name: 'GridListLinks',
            description: 'Grid List with Links',
            isPage: true,
            builder: (_) => const GridListLinks(),
          ),
          BlockEntry(
            name: 'GridListIcons',
            description: 'Grid List with Icons',
            isPage: true,
            builder: (_) => const GridListIcons(),
          ),
        ],
      ),
    ),

    // ── Command Menu ──────────────────────────────────────────────
    GoRoute(
      path: '/command-menu',
      builder: (context, state) => CategoryScreen(
        title: 'Command Menu',
        blocks: [
          BlockEntry(
            name: 'CommandMenuGroups',
            description: 'Command Menu with Groups',
            isPage: true,
            builder: (_) => const CommandMenuGroups(),
          ),
          BlockEntry(
            name: 'CommandMenuShortcuts',
            description: 'Command Menu with Keyboard Shortcuts',
            isPage: true,
            builder: (_) => const CommandMenuShortcuts(),
          ),
          BlockEntry(
            name: 'CommandMenuDocsSearch',
            description: 'Command Menu with Docs Search',
            isPage: true,
            builder: (_) => const CommandMenuDocsSearch(),
          ),
        ],
      ),
    ),
  ],
);

/// Wrapper for dialog blocks — centers a trigger button
class _DialogWrapper extends StatelessWidget {
  final Widget child;
  const _DialogWrapper({required this.child});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(padding: const EdgeInsets.all(24), child: child),
    );
  }
}
