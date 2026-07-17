
# ─────────────────────────────────────────────────────────────────
# Full rename: class names + file names + export paths
# Run from any location — all paths are absolute
# ─────────────────────────────────────────────────────────────────

$ROOT  = "C:\ui\ui_test\blocks_flutter"
$LIB   = "$ROOT\lib\src\blocks"
$EXPORT = "$ROOT\lib\blocks_flutter.dart"
$ALIAS  = "$ROOT\lib\src\aliases.dart"
$HOME_  = "$ROOT\example\lib\home_screen.dart"

# Each entry: [folder, old_file_stem, new_file_stem, OldClass, NewClass]
$renames = @(
  # Login
  @("login","login_01","login_email_google","Login01","LoginEmailGoogle"),
  @("login","login_02","login_email_password_google","Login02","LoginEmailPasswordGoogle"),
  @("login","login_03","login_email_password","Login03","LoginEmailPassword"),
  @("login","login_04","login_social_buttons","Login04","LoginSocialButtons"),
  @("login","login_05","login_card_signup","Login05","LoginCardSignup"),
  @("login","login_06","login_magic_link","Login06","LoginMagicLink"),
  @("login","login_07","login_full_page","Login07","LoginFullPage"),
  @("login","login_08","login_sso","Login08","LoginSSO"),
  @("login","login_09","login_role_selection","Login09","LoginRoleSelection"),
  # Dialogs
  @("dialogs","dialog_01","dialog_confirmation","Dialog01","DialogConfirmation"),
  @("dialogs","dialog_02","dialog_warning","Dialog02","DialogWarning"),
  @("dialogs","dialog_03","dialog_input_field","Dialog03","DialogInputField"),
  @("dialogs","dialog_04","dialog_two_buttons","Dialog04","DialogTwoButtons"),
  @("dialogs","dialog_05","dialog_password_confirm","Dialog05","DialogPasswordConfirm"),
  @("dialogs","dialog_06","dialog_privacy_toggle","Dialog06","DialogPrivacyToggle"),
  @("dialogs","dialog_07","dialog_member_list","Dialog07","DialogMemberList"),
  @("dialogs","dialog_08","dialog_link_share","Dialog08","DialogLinkShare"),
  @("dialogs","dialog_09","dialog_calendar","Dialog09","DialogCalendar"),
  @("dialogs","dialog_10","dialog_multi_step","Dialog10","DialogMultiStep"),
  @("dialogs","dialog_11","dialog_avatar_upload","Dialog11","DialogAvatarUpload"),
  @("dialogs","dialog_12","dialog_notification_prefs","Dialog12","DialogNotificationPrefs"),
  # Stats
  @("stats","stats_01","stats_trending","Stats01","StatsTrending"),
  @("stats","stats_02","stats_borders","Stats02","StatsBorders"),
  @("stats","stats_03","stats_card_layout","Stats03","StatsCardLayout"),
  @("stats","stats_04","stats_badges","Stats04","StatsBadges"),
  @("stats","stats_05","stats_links","Stats05","StatsLinks"),
  @("stats","stats_06","stats_status","Stats06","StatsStatus"),
  @("stats","stats_07","stats_circular_progress","Stats07","StatsCircularProgress"),
  @("stats","stats_08","stats_circular_links","Stats08","StatsCircularLinks"),
  @("stats","stats_09","stats_progress","Stats09","StatsProgress"),
  @("stats","stats_10","stats_area_chart","Stats10","StatsAreaChart"),
  @("stats","stats_11","stats_dashboard","Stats11","StatsDashboard"),
  @("stats","stats_12","stats_usage_dashboard","Stats12","StatsUsageDashboard"),
  @("stats","stats_13","stats_segmented","Stats13","StatsSegmented"),
  @("stats","stats_14","stats_usage_breakdown","Stats14","StatsUsageBreakdown"),
  @("stats","stats_15","stats_value_breakdown","Stats15","StatsValueBreakdown"),
  # Onboarding
  @("onboarding","onboarding_01","onboarding_flow","Onboarding01","OnboardingFlow"),
  @("onboarding","onboarding_02","onboarding_workspace","Onboarding02","OnboardingWorkspace"),
  @("onboarding","onboarding_03","onboarding_steps","Onboarding03","OnboardingSteps"),
  @("onboarding","onboarding_04","onboarding_accordion","Onboarding04","OnboardingAccordion"),
  @("onboarding","onboarding_05","onboarding_activity_feed","Onboarding05","OnboardingActivityFeed"),
  @("onboarding","onboarding_06","onboarding_timeline","Onboarding06","OnboardingTimeline"),
  @("onboarding","onboarding_07","onboarding_deploy_pipeline","Onboarding07","OnboardingDeployPipeline"),
  # Forms
  @("forms","form_01","form_workspace_fields","Form01","FormWorkspaceFields"),
  @("forms","form_02","form_side_labels","Form02","FormSideLabels"),
  @("forms","form_03","form_checkbox_settings","Form03","FormCheckboxSettings"),
  @("forms","form_04","form_package_selection","Form04","FormPackageSelection"),
  @("forms","form_05","form_plan_selection","Form05","FormPlanSelection"),
  # File Upload
  @("file_upload","file_upload_01","file_upload_preview","FileUpload01","FileUploadPreview"),
  @("file_upload","file_upload_02","file_upload_simple","FileUpload02","FileUploadSimple"),
  @("file_upload","file_upload_03","file_upload_multi_dropzone","FileUpload03","FileUploadMultiDropzone"),
  @("file_upload","file_upload_04","file_upload_drag_drop","FileUpload04","FileUploadDragDrop"),
  @("file_upload","file_upload_05","file_upload_progress","FileUpload05","FileUploadProgress"),
  @("file_upload","file_upload_06","file_upload_status_sections","FileUpload06","FileUploadStatusSections"),
  # Tables
  @("tables","table_01","table_accordion","Table01","TableAccordion"),
  @("tables","table_02","table_actions","Table02","TableActions"),
  @("tables","table_03","table_filters","Table03","TableFilters"),
  @("tables","table_04","table_grouped_rows","Table04","TableGroupedRows"),
  @("tables","table_05","table_data","Table05","TableData"),
  # AI Chat
  @("ai_chat","ai_01","ai_chat_voice","Ai01","AiChatVoice"),
  @("ai_chat","ai_02","ai_chat_model_select","Ai02","AiChatModelSelect"),
  @("ai_chat","ai_03","ai_chat_compact","Ai03","AiChatCompact"),
  @("ai_chat","ai_04","ai_chat_file_attach","Ai04","AiChatFileAttach"),
  @("ai_chat","ai_05","ai_chat_elements","Ai05","AiChatElements"),
  # Sidebar
  @("sidebar","sidebar_01","sidebar_collapsible","Sidebar01","SidebarCollapsible"),
  @("sidebar","sidebar_02","sidebar_dashboard_inset","Sidebar02","SidebarDashboardInset"),
  @("sidebar","sidebar_03","sidebar_dashboard_float","Sidebar03","SidebarDashboardFloat"),
  @("sidebar","sidebar_04","sidebar_double_mail","Sidebar04","SidebarDoubleMail"),
  @("sidebar","sidebar_05","sidebar_double","Sidebar05","SidebarDouble"),
  @("sidebar","sidebar_06","sidebar_replacement","Sidebar06","SidebarReplacement"),
  # Grid List
  @("grid_list","grid_list_01","grid_list_dropdown","GridList01","GridListDropdown"),
  @("grid_list","grid_list_02","grid_list_links","GridList02","GridListLinks"),
  @("grid_list","grid_list_03","grid_list_icons","GridList03","GridListIcons"),
  # Command Menu
  @("command_menu","command_menu_01","command_menu_groups","CommandMenu01","CommandMenuGroups"),
  @("command_menu","command_menu_02","command_menu_shortcuts","CommandMenu02","CommandMenuShortcuts"),
  @("command_menu","command_menu_03","command_menu_docs_search","CommandMenu03","CommandMenuDocsSearch")
)

foreach ($r in $renames) {
    $folder   = $r[0]; $oldStem = $r[1]; $newStem = $r[2]
    $oldClass = $r[3]; $newClass = $r[4]

    $oldPath = "$LIB\$folder\$oldStem.dart"
    $newPath = "$LIB\$folder\$newStem.dart"

    if (-not (Test-Path $oldPath)) {
        Write-Host "  MISS $oldPath"; continue
    }

    # 1. Rename class name inside the file
    $content = Get-Content $oldPath -Raw -Encoding UTF8
    $updated = $content -replace "\b$oldClass\b", $newClass
    Set-Content $oldPath $updated -Encoding UTF8 -NoNewline

    # 2. Rename the file itself
    Rename-Item $oldPath $newPath -Force
    Write-Host "  OK  $oldStem.dart -> $newStem.dart  ($oldClass -> $newClass)"
}

# ── Update blocks_flutter.dart export paths ───────────────────────────────────
Write-Host "`n=== Updating blocks_flutter.dart ==="
$exp = Get-Content $EXPORT -Raw -Encoding UTF8
foreach ($r in $renames) {
    $oldStem = $r[1]; $newStem = $r[2]
    $exp = $exp -replace [regex]::Escape($oldStem + ".dart"), ($newStem + ".dart")
}
Set-Content $EXPORT $exp -Encoding UTF8 -NoNewline
Write-Host "  OK"

# ── Update aliases.dart import paths ─────────────────────────────────────────
if (Test-Path $ALIAS) {
    Write-Host "`n=== Updating aliases.dart ==="
    $ali = Get-Content $ALIAS -Raw -Encoding UTF8
    foreach ($r in $renames) {
        $oldStem = $r[1]; $newStem = $r[2]
        $ali = $ali -replace [regex]::Escape($oldStem + ".dart"), ($newStem + ".dart")
    }
    Set-Content $ALIAS $ali -Encoding UTF8 -NoNewline
    Write-Host "  OK"
}

# ── Update home_screen.dart class references ─────────────────────────────────
Write-Host "`n=== Updating home_screen.dart ==="
$home = Get-Content $HOME_ -Raw -Encoding UTF8
foreach ($r in $renames) {
    $oldClass = $r[3]; $newClass = $r[4]
    $home = $home -replace "\b$oldClass\b", $newClass
}
Set-Content $HOME_ $home -Encoding UTF8 -NoNewline
Write-Host "  OK"

Write-Host "`n=== ALL DONE ==="
