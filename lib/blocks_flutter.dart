/// blocks_flutter — Beautiful Flutter UI blocks inspired by blocks.so
///
/// Import this single file to get access to all blocks, themes, and widgets:
/// ```dart
/// import 'package:blocks_flutter/blocks_flutter.dart';
/// ```
library;

// ── Theme ────────────────────────────────────────────────────────────────────
export 'src/theme/app_colors.dart';
export 'src/theme/app_text_styles.dart';
export 'src/theme/app_theme.dart';

// ── Base Widgets ─────────────────────────────────────────────────────────────
export 'src/widgets/blocks_button.dart';
export 'src/widgets/blocks_input.dart';
export 'src/widgets/blocks_card.dart';
export 'src/widgets/blocks_badge.dart';
export 'src/widgets/blocks_avatar.dart';

// ── Login & Signup (9 blocks) ────────────────────────────────────────────────
export 'src/blocks/login/login_email_google.dart';
export 'src/blocks/login/login_email_password_google.dart';
export 'src/blocks/login/login_email_password.dart';
export 'src/blocks/login/login_social_buttons.dart';
export 'src/blocks/login/login_card_signup.dart';
export 'src/blocks/login/login_magic_link.dart';
export 'src/blocks/login/login_full_page.dart';
export 'src/blocks/login/login_sso.dart';
export 'src/blocks/login/login_role_selection.dart';

// ── Dialogs (12 blocks) ──────────────────────────────────────────────────────
export 'src/blocks/dialogs/dialog_confirmation.dart';
export 'src/blocks/dialogs/dialog_warning.dart';
export 'src/blocks/dialogs/dialog_input_field.dart';
export 'src/blocks/dialogs/dialog_two_buttons.dart';
export 'src/blocks/dialogs/dialog_password_confirm.dart';
export 'src/blocks/dialogs/dialog_privacy_toggle.dart';
export 'src/blocks/dialogs/dialog_member_list.dart';
export 'src/blocks/dialogs/dialog_link_share.dart';
export 'src/blocks/dialogs/dialog_calendar.dart';
export 'src/blocks/dialogs/dialog_multi_step.dart';
export 'src/blocks/dialogs/dialog_avatar_upload.dart';
export 'src/blocks/dialogs/dialog_notification_prefs.dart';

// ── Stats (15 blocks) ────────────────────────────────────────────────────────
export 'src/blocks/stats/stats_trending.dart';
export 'src/blocks/stats/stats_borders.dart';
export 'src/blocks/stats/stats_card_layout.dart';
export 'src/blocks/stats/stats_badges.dart';
export 'src/blocks/stats/stats_links.dart';
export 'src/blocks/stats/stats_status.dart';
export 'src/blocks/stats/stats_circular_progress.dart';
export 'src/blocks/stats/stats_circular_links.dart';
export 'src/blocks/stats/stats_progress.dart';
export 'src/blocks/stats/stats_area_chart.dart';
export 'src/blocks/stats/stats_dashboard.dart';
export 'src/blocks/stats/stats_usage_dashboard.dart';
export 'src/blocks/stats/stats_segmented.dart';
export 'src/blocks/stats/stats_usage_breakdown.dart';
export 'src/blocks/stats/stats_value_breakdown.dart';

// ── Onboarding (7 blocks) ─────────────────────────────────────────────────────
export 'src/blocks/onboarding/onboarding_flow.dart';
export 'src/blocks/onboarding/onboarding_workspace.dart';
export 'src/blocks/onboarding/onboarding_steps.dart';
export 'src/blocks/onboarding/onboarding_accordion.dart';
export 'src/blocks/onboarding/onboarding_activity_feed.dart';
export 'src/blocks/onboarding/onboarding_timeline.dart';
export 'src/blocks/onboarding/onboarding_deploy_pipeline.dart';

// ── Forms (5 blocks) ──────────────────────────────────────────────────────────
export 'src/blocks/forms/form_workspace_fields.dart';
export 'src/blocks/forms/form_side_labels.dart';
export 'src/blocks/forms/form_checkbox_settings.dart';
export 'src/blocks/forms/form_package_selection.dart';
export 'src/blocks/forms/form_plan_selection.dart';

// ── File Upload (6 blocks) ────────────────────────────────────────────────────
export 'src/blocks/file_upload/file_upload_preview.dart';
export 'src/blocks/file_upload/file_upload_simple.dart';
export 'src/blocks/file_upload/file_upload_multi_dropzone.dart';
export 'src/blocks/file_upload/file_upload_drag_drop.dart';
export 'src/blocks/file_upload/file_upload_progress.dart';
export 'src/blocks/file_upload/file_upload_status_sections.dart';

// ── Tables (5 blocks) ─────────────────────────────────────────────────────────
export 'src/blocks/tables/table_accordion.dart';
export 'src/blocks/tables/table_actions.dart';
export 'src/blocks/tables/table_filters.dart';
export 'src/blocks/tables/table_grouped_rows.dart';
export 'src/blocks/tables/table_data.dart';

// ── AI Chat (5 blocks) ────────────────────────────────────────────────────────
export 'src/blocks/ai_chat/ai_chat_voice.dart';
export 'src/blocks/ai_chat/ai_chat_model_select.dart';
export 'src/blocks/ai_chat/ai_chat_compact.dart';
export 'src/blocks/ai_chat/ai_chat_file_attach.dart';
export 'src/blocks/ai_chat/ai_chat_elements.dart';

// ── Sidebar (6 blocks) ────────────────────────────────────────────────────────
export 'src/blocks/sidebar/sidebar_collapsible.dart';
export 'src/blocks/sidebar/sidebar_dashboard_inset.dart';
export 'src/blocks/sidebar/sidebar_dashboard_float.dart';
export 'src/blocks/sidebar/sidebar_double_mail.dart';
export 'src/blocks/sidebar/sidebar_double.dart';
export 'src/blocks/sidebar/sidebar_replacement.dart';

// ── Grid List (3 blocks) ──────────────────────────────────────────────────────
export 'src/blocks/grid_list/grid_list_dropdown.dart';
export 'src/blocks/grid_list/grid_list_links.dart';
export 'src/blocks/grid_list/grid_list_icons.dart';

// ── Command Menu (3 blocks) ───────────────────────────────────────────────────
export 'src/blocks/command_menu/command_menu_groups.dart';
export 'src/blocks/command_menu/command_menu_shortcuts.dart';
export 'src/blocks/command_menu/command_menu_docs_search.dart';

// ── Descriptive Aliases ───────────────────────────────────────────────────────
// Use LoginEmailGoogle() instead of Login01(), DialogConfirmation instead of
// Dialog01, etc. — see src/aliases.dart for the full list.
