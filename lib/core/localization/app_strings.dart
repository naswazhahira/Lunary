import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/cycle_provider.dart';
import '../providers/locale_controller.dart';

class AppStrings {
  static String get(String lang, String key, [Map<String, String>? args]) {
    var text = _t[lang]?[key] ?? _t['en']?[key] ?? key;
    args?.forEach((k, v) => text = text.replaceAll('{$k}', v));
    return text;
  }

  static const Map<String, Map<String, String>> _t = {
    'en': {
      // Navigasi
      'nav_cycle': 'Cycle',
      'nav_calendar': 'Calendar',
      'nav_lunary_ai': 'Lunary AI',
      'nav_insights': 'Insights',
      'nav_profile': 'Profile',

      // Umum
      'guest': 'Guest',
      'day_n': 'Day {n}',
      'see_all': 'See All',
      'maybe_later': 'Maybe Later',

      // Fase siklus
      'phase_none': 'No Data',
      'phase_period': 'Period',
      'phase_follicular': 'Follicular Phase',
      'phase_fertile': 'Fertile Window',
      'phase_luteal': 'Luteal Phase',
      'chance_none': 'Log your period in Calendar',
      'chance_high': 'high chance of getting pregnant',
      'chance_low': 'low chance of getting pregnant',

      // Home
      'hi_name': 'Hi, {name}',
      'no_data_yet': 'No data yet',
      'articles_tips': 'Articles & Tips for You',

      // Calendar
      'period_tracker': 'Period Tracker',
      'understand_cycle': 'Understand your cycle',
      'cant_log_future': "Can't log a future date",
      'marked_period': 'Marked as period',
      'toggle_period': 'Toggle period status',
      'log_period': 'Log Period',
      'period_on': 'Period (On)',
      'cycle_status': 'Cycle Status',
      'days_to_next_period': 'days to next period',
      'days_to_ovulation': 'days to ovulation',

      // Legenda
      'legend_period': 'Period',
      'legend_predicted': 'Predicted',
      'legend_fertile': 'Fertile',
      'legend_ovulation': 'Ovulation',

      // App settings
      'settings_title': 'App settings',
      'theme': 'Theme',
      'theme_subtitle': 'Choose the colors Lunary uses across the whole app',
      'preview': 'Preview',
      'saved_on_device': 'Your choice is saved on this device.',
      'language': 'Language',
      'language_subtitle': 'Choose the language used across the whole app',

      // Dialog akses terbatas
      'limited_access': 'Limited Access',
      'limited_access_body':
      'This feature requires an account so your health data can be safely stored in the cloud.',
      'login_register': 'Login / Register',

      // Bulan
      'month_1': 'January', 'month_2': 'February', 'month_3': 'March',
      'month_4': 'April', 'month_5': 'May', 'month_6': 'June',
      'month_7': 'July', 'month_8': 'August', 'month_9': 'September',
      'month_10': 'October', 'month_11': 'November', 'month_12': 'December',

      // Home (tambahan)
      'there': 'There',
      'popup_title': 'Log Your Symptoms Today?',
      'popup_body': 'Logging how your body feels regularly helps Lunary AI give you more accurate cycle predictions.',
      'log_now': 'Log Now',

      'art1_category': 'Health Tips',
      'art1_title': 'How to Keep Your Mood & Energy Up During the Follicular Phase',
      'art1_summary': 'Learn the right nutrition & light exercise...',
      'art1_content': 'The follicular phase starts on the first day of your period and lasts until ovulation. As estrogen rises, many people notice more energy, better focus, and a brighter mood.\n\nMake the Most of Your Energy\nThis is a great time to start new projects, try more challenging workouts, and be social. Your body recovers faster during this phase, so strength training and cardio feel easier.\n\nNutrition Tips\n- Eat iron-rich foods such as spinach, lean beef, and lentils to replenish what you lost during your period.\n- Add fresh vegetables, fermented foods, and whole grains to support rising estrogen levels.\n- Stay hydrated throughout the day.\n\nLight Exercise Ideas\nBrisk walking, cycling, swimming, and yoga flows are all good choices. Listen to your body and rest when you need to.',
      'art2_category': 'Nutrition',
      'art2_title': 'Iron-Rich Foods to Boost Your Stamina',
      'art2_summary': 'The best healthy daily menu recommendations...',
      'art2_content': 'Iron is essential for producing red blood cells that carry oxygen throughout your body. During your period, you lose iron through bleeding, which can leave you feeling tired, dizzy, or weak.\n\nBest Iron Sources\n- Spinach, kale, and other leafy greens\n- Lean red meat, chicken, and liver\n- Lentils, chickpeas, and kidney beans\n- Tofu, tempeh, and pumpkin seeds\n- Eggs and fortified cereals\n\nBoost Absorption\nPair iron-rich foods with vitamin C, such as oranges, strawberries, tomatoes, or bell peppers. Try to avoid drinking tea or coffee with your meals, as they can reduce iron absorption.\n\nIf you often feel extremely tired or look pale, talk to a doctor about checking for iron deficiency.',
      'art3_category': 'Exercise',
      'art3_title': 'Gentle Yoga Poses for Your Cycle',
      'art3_summary': 'Safe stretches to relax your muscles...',
      'art3_content': "Gentle movement improves blood circulation in the pelvic area and can ease cramps, bloating, and tension without overloading your body.\n\n1. Child's Pose (Balasana)\nSit back on your heels and lower your chest toward the floor, arms extended forward. This stretches the lower back and relaxes the hips.\n\n2. Cat-Cow Pose\nOn hands and knees, alternate between arching and rounding your spine. It loosens the spine and gently massages the abdominal muscles.\n\n3. Reclining Butterfly Pose\nLie on your back, bring the soles of your feet together, and let your knees fall open. This opens the hips and calms the nervous system.\n\n4. Legs-Up-the-Wall Pose\nRest your legs against a wall for 5 to 10 minutes to relieve heaviness and lower back discomfort.\n\nHold each pose for 5 to 8 slow breaths, and stop if anything feels painful.",

      // Umum
      'cancel': 'Cancel', 'delete': 'Delete', 'confirm': 'Confirm', 'got_it': 'Got it',
      'done': 'Done', 'allow': 'Allow', 'not_now': 'Not now', 'log_out': 'Log out',
      'edit': 'Edit', 'change': 'Change', 'off': 'Off', 'select': 'Select',

// Foto profil
      'pf_photo_updated': 'Profile picture updated successfully!',
      'pf_photo_failed': 'Failed to pick image: {error}',
      'pf_photo_removed': 'Profile photo removed.',
      'pf_delete_photo_title': 'Delete profile photo',
      'pf_delete_photo_body': 'Are you sure you want to remove your profile photo?',
      'pf_add_photo': 'Add profile photo',
      'pf_photo': 'Profile photo',
      'pf_change_photo': 'Change profile photo',
      'pf_take_photo': 'Take photo',
      'pf_choose_gallery': 'Choose from gallery',
      'pf_add_photo_link': 'Add Profile Photo',
      'pf_change_picture': 'Change Profile Picture',

// Validasi & simpan
      'pf_err_name': 'Name cannot be empty',
      'pf_err_email': 'Please enter a valid email address',
      'pf_err_height': 'Please enter a valid height',
      'pf_err_weight': 'Please enter a valid weight',
      'pf_updated': 'Profile updated successfully!',

// Akun
      'pf_logout_body': 'Are you sure you want to log out? Your data stays on this device.',
      'pf_confirm_pw': 'Confirm your password',
      'pf_enter_pw': 'Enter your password',
      'pf_delete_account_title': 'Delete My Account',
      'pf_delete_account_body': 'Are you sure? All of your period cycle data and health history will be permanently deleted.',
      'pf_account_deleted': 'Account deleted successfully.',

// Sheet privasi
      'pf_privacy_sheet_title': 'How Lunary protects your privacy',
      'pf_privacy_sheet_intro': 'Your cycle and health information is personal. Here is how we keep it safe and under your control.',
      'pf_pp1_t': 'We never sell your data',
      'pf_pp1_d': 'Your personal and health information is never sold to advertisers or third parties.',
      'pf_pp2_t': 'Your data stays on your device',
      'pf_pp2_d': 'Your logged cycle data is kept on this device, and logging out does not erase it.',
      'pf_pp3_t': 'You are in control',
      'pf_pp3_d': 'Choose which optional permissions you give in Manage your consent, and change them anytime.',
      'pf_pp4_t': 'Delete anytime',
      'pf_pp4_d': 'When you delete your account, your profile and all logged cycle and health data are permanently removed.',
      'pf_pp5_t': 'Security notifications',
      'pf_pp5_d': 'We notify you by email about potentially suspicious activity related to your account.',
      'pf_pp6_t': 'Only what we need',
      'pf_pp6_d': 'We only ask for the information needed to track your cycle and make your predictions useful.',

// Sheet consent
      'pf_consent_title': 'Manage your consent',
      'pf_consent_intro': 'Choose how Lunary may use your information. You can change these choices at any time.',
      'pf_c1_t': 'Cycle & health data',
      'pf_c1_d': 'Needed to log your periods and calculate predictions. Required to use Lunary.',
      'pf_c2_t': 'Analytics & app improvement',
      'pf_c2_d': 'Share anonymous usage information to help us fix bugs and improve the app.',
      'pf_c3_t': 'Personalized insights',
      'pf_c3_d': 'Use your logged data to give you tips and insights that fit your cycle.',
      'pf_c4_t': 'Product updates & offers',
      'pf_c4_d': 'Receive news about new features and updates from Lunary.',
      'pf_withdraw_all': 'Withdraw all optional consent',
      'pf_withdrawn': 'Optional consent withdrawn.',
      'pf_consent_saved': 'Consent preferences saved.',

// Halaman utama profil
      'pf_charts_reports': 'Charts & reports',
      'pf_cycle_ovulation': 'Cycle and ovulation',
      'pf_cycle_type': 'Cycle type',
      'pf_reminders': 'Reminders',
      'pf_privacy_settings': 'Privacy settings',
      'pf_help_center': 'Help Center',
      'pf_protected_title': 'Your data is protected',
      'pf_protected_body': 'Your privacy is our top priority. Your data will never be sold and can be deleted at any time.',
      'pf_learn_more': 'Learn more',
      'pf_edit_info': 'Edit info',
      'pf_complete_profile': 'Complete your profile to get more accurate insights.',
      'pf_login_title': 'Log in',
      'pf_login_body': 'Log in or create an account to back up your cycle data and enjoy all features.',
      'pf_login_signup': 'Log in / Sign up',

// Edit profil
      'pf_edit_profile': 'Edit Profile',
      'pf_full_name': 'Full Name',
      'pf_email': 'Email',
      'pf_dob': 'Date of Birth',
      'pf_dob_hint': 'Select Date of Birth',
      'pf_gender': 'Gender',
      'pf_gender_hint': 'Select Gender',
      'gender_female': 'Female', 'gender_male': 'Male', 'gender_other': 'Other', 'gender_na': 'Prefer not to say',
      'pf_metric': 'Metric system (kg, cm)',
      'pf_using_metric': 'Using kg and cm',
      'pf_using_imperial': 'Using lb and in',
      'pf_height': 'Height',
      'pf_weight': 'Weight',
      'pf_eg': 'e.g. {v}',
      'pf_save_changes': 'Save Changes',

// Reminders
      'pf_notif_blocked': 'Notifications are blocked. Please allow them in your phone settings.',
      'pf_alarm_needed': 'Please allow "Alarms & reminders" for Lunary, then come back.',
      'pf_rem_set': '{title} set for {time}',
      'pf_rem_off': '{title} turned off',
      'pf_rem_fail': 'Could not set the alarm. Please check the alarm permission.',
      'pf_alarm_title': 'Allow Lunary to use alarms?',
      'pf_alarm_body': 'Lunary needs permission to send notifications and set alarms so your reminders ring at the time you choose.',
      'rem_sec_med': 'Medication & contraception',
      'rem_sec_life': 'Lifestyle',
      'rem_pill_title': 'Contraception pill', 'rem_pill_body': 'Time to take your pill.',
      'rem_weight_title': 'Log weight', 'rem_weight_body': 'Time to log your weight.',
      'rem_sleep_title': 'Log bedtime', 'rem_sleep_body': "Don't forget to log your bedtime.",
      'rem_water_title': 'Drink water', 'rem_water_body': 'Stay hydrated! Time for a glass of water.',
      'rem_temp_title': 'Log temperature', 'rem_temp_body': 'Take and log your basal body temperature.',

// Pengaturan siklus
      'pf_cycle_length': 'Cycle length (days)',
      'pf_period_length': 'Period length (days)',
      'pf_cycle_len_desc': 'The app predicts based on your cycle length and period length settings. However, if you log your periods regularly, predictions will follow the data you have logged.',
      'pf_pregnancy_chance': 'Chance of pregnancy',
      'pf_pregnancy_desc': 'If you turn this off, only your ovulation day will be shown.',
      'pf_luteal': 'Luteal phase (days)',
      'pf_luteal_desc': 'The luteal phase is the time between ovulation and the start of your next period. If you know how long your luteal phase is, enter it for more accurate ovulation predictions.',
      'pf_show_cycle_days': 'Show cycle days',
      'pf_show_cycle_days_desc': 'Cycle days (day 1, 2, 3, etc.) will be shown right above the calendar dates.',

// Halaman privasi
      'pf_privacy_title': 'Privacy Settings',
      'pf_general': 'General',
      'pf_about_privacy': 'About Lunary privacy',
      'pf_about_privacy_sub': 'See how Lunary keeps your data safe.',
      'pf_my_privacy': 'My Privacy',
      'pf_manage_consent_sub': 'Choose and control your privacy options.',
      'pf_always_active': 'ALWAYS ACTIVE',
      'pf_security_notif': 'Security notifications',
      'pf_security_notif_body': 'You will automatically receive notifications about potentially suspicious activity related to your account.',
      'pf_security_notif_note': 'Security notifications will be sent to the email linked to your Lunary account.',
      'pf_delete_my_account': 'Delete my account',
      'pf_delete_my_account_sub': 'Permanently delete your account and all data.',

// Help center
      'pf_how_help': 'How can we help you?',
      'pf_search_help': 'Search help topics...',
      'pf_no_topics': 'No help topics found.',
      'pf_ask_ai_instead': 'Ask Lunary AI instead',
      'pf_still_help': 'Still need help?',
      'pf_still_help_body': "Can't find your answer? Ask Lunary AI and get help right away.",
      'pf_ask_ai': 'Ask Lunary AI',

      'faq_cat_start': 'Getting Started',
      'faq_start_1_q': 'How do I register an account?',
      'faq_start_1_a': 'Open the Profile tab, tap "Log in / Sign up", then choose Sign Up and fill in your name, email, and password.',
      'faq_start_2_q': 'Do I need an account to use Lunary?',
      'faq_start_2_a': 'You can explore the app without an account. Logging in lets you keep your profile and cycle data tied to your account.',
      'faq_start_3_q': 'How do I track my period cycle?',
      'faq_start_3_a': 'Go to the Calendar tab, select the date your period started, and tap "Log Period". Your cycle predictions will update automatically.',
      'faq_start_4_q': 'I logged the wrong date. How do I fix it?',
      'faq_start_4_a': 'Tap the first day of your logged period to remove it entirely, or tap the correct start date to replace it.',

      'faq_cat_cycle': 'Cycle & Predictions',
      'faq_cycle_1_q': 'How does Lunary predict my next period?',
      'faq_cycle_1_a': 'Lunary looks at the dates of your previously logged periods and calculates your average cycle length to estimate the next one.',
      'faq_cycle_2_q': 'Why is my prediction not accurate?',
      'faq_cycle_2_a': 'Predictions get better the more cycles you log. Stress, illness, travel, and hormonal changes can also shift your cycle.',
      'faq_cycle_3_q': 'What is the fertile window and ovulation day?',
      'faq_cycle_3_a': 'Ovulation usually happens around 12 to 16 days before your next period. The fertile window is the few days before and including ovulation.',
      'faq_cycle_4_q': 'My cycle is irregular. Can I still use Lunary?',
      'faq_cycle_4_a': 'Yes. Keep logging every period so the app can learn your pattern. For irregular cycles, treat predictions as estimates, not exact dates.',
      'faq_cycle_5_q': 'Can I use Lunary as birth control?',
      'faq_cycle_5_a': 'No. Lunary is a tracking tool and its predictions are estimates, so it should not be used as a contraceptive method.',

      'faq_cat_acct': 'Profile & Account',
      'faq_acct_1_q': 'How do I change my name or email?',
      'faq_acct_1_a': 'Go to Edit Profile, update your name or email, and tap Save Changes.',
      'faq_acct_2_q': 'How do I add, change, or delete my profile photo?',
      'faq_acct_2_a': 'Tap your profile picture. If you have no photo yet, choose Take photo or Choose from gallery. If you already have one, you can Edit, Change, or Delete it.',
      'faq_acct_3_q': 'How do I switch between metric and imperial units?',
      'faq_acct_3_a': 'Open Edit Profile and use the "Metric system" switch above the height and weight fields. Your existing values are converted automatically.',
      'faq_acct_4_q': 'How do I log out?',
      'faq_acct_4_a': 'Open the Profile tab and tap "Log out" below the settings list.',
      'faq_acct_5_q': 'How do I delete my account?',
      'faq_acct_5_a': 'Go to Privacy Settings > Delete my account. This also removes your logged cycle data.',

      'faq_cat_priv': 'Privacy & Security',
      'faq_priv_1_q': 'Is my data shared or sold?',
      'faq_priv_1_a': 'No. Your data is never sold. You can read more under Privacy Settings > About Lunary privacy.',
      'faq_priv_2_q': 'How do I change what data I consent to?',
      'faq_priv_2_a': 'Go to Privacy Settings > Manage your consent, then turn the optional permissions on or off at any time.',
      'faq_priv_3_q': 'What are security notifications?',
      'faq_priv_3_a': 'They are alerts about potentially suspicious activity on your account. They are always active and are sent to the email linked to your Lunary account.',
      'faq_priv_4_q': 'Can I delete all my data?',
      'faq_priv_4_a': 'Yes. Deleting your account permanently removes your profile and all logged cycle and health data.',

      'faq_cat_fix': 'Troubleshooting',
      'faq_fix_1_q': 'My profile photo does not change.',
      'faq_fix_1_a': 'Make sure Lunary is allowed to access your photos or camera in your phone settings, then try again.',
      'faq_fix_2_q': 'My changes were not saved.',
      'faq_fix_2_a': 'After editing your profile, always tap "Save Changes" at the bottom of the Edit Profile page.',
      'faq_fix_3_q': 'I cannot log in.',
      'faq_fix_3_a': 'Check that your email and password are correct. If the problem continues, try signing up again with the same email you used before.',
      'faq_fix_4_q': 'The app is slow or acting strange.',
      'faq_fix_4_a': 'Close and reopen the app. If the issue stays, update Lunary to the latest version.',

      // ===== Cycle Insights=====
      'cycle_insights': 'Cycle Insights',
      'days_before_next_period':
      'There are {n} days before your next period starts.',
      'log_first_period':
      'Log your first period so Lunary can start predicting your cycle.',
      'ring_follicular': 'Follicular',
      'ring_fertile_window': 'Fertile window',
      'ring_luteal': 'Luteal',
      'symptom_prediction': 'Symptom prediction',
      'symptom_prediction_body':
      'Feeling a bit low-energy today is normal, your hormones are still finding their rhythm.',
      'symptom_dry_hair': 'Dry hair',
      'symptom_tired': 'Tired',
      'fertility_level': 'Fertility level',
      'fertility': 'Fertility',
      'ovulation_in_days': 'Estimated ovulation in {n} days.',
      'ovulation_no_data': 'Not enough data yet to predict ovulation.',
      'hormonal_changes': 'Hormonal changes',
      'hormonal_body': 'Estrogen and progesterone levels gradually increase.',
      'estrogen': 'Estrogen',
      'progesterone': 'Progesterone',
      'lifestyle_guide': 'Lifestyle guide - {phase}',
      'sex_tips': 'Sex tips',
      'sex_tips_body':
      'Use water-based lubricants if you feel dry - they are safer for condoms than oil-based ones.',
      'diet_tips': 'Diet tips',
      'diet_tips_body':
      'Reduce saturated fat intake to help maintain a healthy weight and hormonal balance.',
      'exercise_tips': 'Exercise tips',
      'exercise_tips_body':
      'Gentle walking, light cardio, or yoga suits this phase well to keep your energy balanced.',

      // ===== Singkatan hari =====
      'wd_0': 'SUN', 'wd_1': 'MON', 'wd_2': 'TUE', 'wd_3': 'WED',
      'wd_4': 'THU', 'wd_5': 'FRI', 'wd_6': 'SAT',

      'legend_predict_period': 'Predict Period',

      // ===== Insights: section & kategori =====
      "ins_s1": "Knowing Your Cycle",
      "ins_s2": "Menstrual FAQs",
      "ins_s3": "Easing the Discomfort",
      "ins_c1": "Understanding the Menstrual Cycle",
      "ins_c2": "Hormones & Balance",
      "ins_c3": "Menstrual Duration Variability",
      "ins_c4": "Basal Body Temperature (BBT)",
      "ins_c5": "Irregular Periods",
      "ins_c6": "Delayed Menstruation",
      "ins_c7": "Spotting vs Normal Flow",
      "ins_c8": "Heavy Bleeding (Menorrhagia)",
      "ins_c9": "Relieving Period Cramps",
      "ins_c10": "Managing Mood Swings",
      "ins_c11": "Nutrition & Diet Tips",
      "ins_c12": "Exercise & Stretches",

      // ===== Artikel 1 =====
      "ins_a1_title": "Understanding Your Period — What Happens During Your Menstrual Cycle?",
      "ins_a1_summary": "Your menstrual cycle is more than the days when you experience bleeding. It is a recurring process involving hormones, the ovaries, and the uterus that prepares the body for a possible pregnancy.",
      "ins_a1_content": """Introduction
Your menstrual cycle is more than the days when you experience bleeding. It is a recurring process involving hormones, the ovaries, and the uterus that prepares the body for a possible pregnancy.

Understanding this process can help you recognize changes in your body, estimate when your next period may begin, and identify symptoms that deserve attention.

Although many people describe the menstrual cycle as lasting 28 days, cycles do not always follow the same schedule. Cycle length and symptoms can vary from person to person and sometimes from month to month.

A menstrual tracker can help you observe these changes without expecting your body to follow an exact calendar every time.

1. The Menstrual Phase: When Your Period Begins
The first day of menstrual bleeding is counted as Day 1 of your cycle.

During this phase, the uterus sheds the lining that developed during the previous cycle. This lining leaves the body through the vagina as menstrual blood and tissue.

Menstrual bleeding commonly lasts around two to seven days, although individual experiences vary.

You may experience symptoms such as:
- Abdominal or lower-back cramps.
- Fatigue or lower energy.
- Headaches.
- Bloating.
- Changes in appetite.
- Emotional sensitivity.

These symptoms are not identical for everyone. Some people feel relatively comfortable during menstruation, while others experience symptoms that affect their daily routines.

What can help?
Prioritize comfort, eat regular meals, stay hydrated, and use heat therapy if you experience cramps. Record your bleeding intensity and symptoms in your tracker to understand your personal pattern.

2. The Follicular Phase: Preparing for Ovulation
The follicular phase begins on the first day of your period and continues until ovulation.

During this phase, the brain releases hormones that stimulate the ovaries to develop follicles. Each follicle contains an immature egg, and usually one becomes dominant. Meanwhile, estrogen levels rise and help the uterine lining develop again.

As your period ends, you may notice that your energy levels or mood begin to improve. However, these changes are not guaranteed, and they should not be treated as rules for how you must feel.

Some people notice changes in cervical mucus as ovulation approaches. It may become clearer, wetter, and more slippery.

What can help?
Use this time to observe your energy, sleep, and mood. If you feel more energetic, you may enjoy scheduling activities that require concentration or physical effort. If you do not notice a difference, that is also normal.

3. The Ovulation Phase: When an Egg Is Released
Ovulation occurs when an ovary releases an egg. In a typical cycle, this happens before the next period, but the exact timing varies.

Ovulation is often estimated as occurring about 14 days before the next menstrual period rather than always on Day 14. A calendar-based prediction cannot confirm the exact day ovulation occurs.

Some people notice mild pelvic discomfort, changes in cervical mucus, or an increase in sexual desire around this time. Others notice no obvious symptoms.

Pregnancy is possible when sperm are present around the fertile window, which includes the days leading up to ovulation and shortly afterward.

What can help?
If you are tracking your cycle for general health awareness, record any changes you observe. If you are trying to avoid pregnancy, do not rely on a period-tracking app alone as a contraceptive method.

4. The Luteal Phase: Preparing for the Next Period
After ovulation, the body produces more progesterone to support the uterine lining. If pregnancy does not occur, hormone levels eventually fall, and the next menstrual period begins.

During the luteal phase, some people experience premenstrual syndrome (PMS).

Possible symptoms include:
- Mood swings or irritability.
- Breast tenderness.
- Bloating.
- Food cravings.
- Headaches.
- Changes in sleep.
- Fatigue or difficulty concentrating.

PMS symptoms may begin in the days or weeks before menstruation and usually improve after the period starts. Their intensity can vary between individuals and cycles.

What can help?
Maintain regular sleep, eat balanced meals, stay physically active when comfortable, and plan time for relaxation. Tracking symptoms across several cycles can help you understand whether they follow a recurring pattern.

Why Is Tracking Your Cycle Important?
Recording your period is useful for more than predicting the next bleeding date. It can help you recognize changes in your menstrual health.

Consider tracking the following:
- Period start and end dates: Helps estimate cycle length and bleeding duration
- Bleeding intensity: Helps identify unusually heavy or light periods
- Pain level: Reveals patterns in cramps and discomfort
- Mood: Helps you recognize recurring emotional changes
- Sleep and energy: Helps you observe changes in fatigue and rest
- Other symptoms: Creates a useful record for healthcare appointments

A tracking app estimates future dates based on information you have entered. It cannot diagnose a condition, confirm ovulation, or guarantee when your next period will begin.

What Is a Normal Menstrual Cycle?
There is no single cycle length that applies to everyone. For many adults, cycles around 21–35 days can be normal, while cycle patterns may be more variable during adolescence and around the transition to menopause.

A period that changes occasionally does not automatically indicate a health problem. However, repeated irregularity, unusually heavy bleeding, severe pain, or a sudden change from your usual pattern deserves attention.

Final Thoughts
Understanding the menstrual cycle helps you recognize what is happening inside your body rather than treating every symptom as a surprise.

By tracking your dates, symptoms, and personal experiences, you can develop a clearer picture of your cycle. The goal is not to make your body follow a perfect schedule, but to help you recognize your normal patterns and notice meaningful changes.""",

      // ===== Artikel 2 & 3 =====
      "ins_a2_title": "Meet the 4 Main Hormones That Control the Female Cycle",
      "ins_a2_summary": "Estrogen, Progesterone, FSH, and LH: how they work, what they do in the body, and the effects of imbalance.",
      "ins_a2_content": """The female reproductive system is carefully regulated by four main hormones:

1. Estrogen:
This hormone builds and thickens the uterine lining, improves skin elasticity, supports bone health, and triggers the production of fertile cervical mucus.

2. Progesterone:
Maintained after ovulation to calm the uterus and support pregnancy. Progesterone has a calming effect on the nervous system, but high levels without enough estrogen to balance it can cause bloating, constipation, and breast tenderness.

3. FSH (Follicle Stimulating Hormone):
Produced by the pituitary gland in the brain to control the maturation of egg follicles in the ovaries.

4. LH (Luteinizing Hormone):
The main trigger for ovulation. Without a sufficient LH surge, the egg will not be released from the follicle.""",

      "ins_a3_title": "Signs of Hormonal Imbalance in Women",
      "ins_a3_summary": "Physical and mental signs when estrogen and progesterone are out of balance.",
      "ins_a3_content": """Hormonal imbalance often results from chronic stress, poor diet, or certain medical conditions. Signs include:

- Irregular periods or frequently skipped months.
- Stubborn acne around the jawline and chin.
- Weight gain that is hard to control.
- Excessive tiredness even when you get enough sleep.
- Extreme mood swings and high anxiety before your period.""",

      // ===== Artikel 4 =====
      "ins_a4_title": "Why Does Period Duration Vary Between 3 to 7 Days?",
      "ins_a4_summary": "Learn why menstrual bleeding length varies from person to person, what is considered clinically normal, and what medical research says.",
      "ins_a4_content": """Introduction
Have you ever wondered why your period lasts for 3 days while someone else experiences bleeding for 7 days?

Menstrual duration variability is a completely normal physiological phenomenon. According to global reproductive health standards, a normal period duration ranges anywhere from 2 to 8 days (averaging 3 to 7 days). Both 3-day and 7-day cycles fall comfortably within the medically healthy spectrum.

Why Does the Duration Vary?
1. Hormonal Dynamics (Estrogen & Progesterone)
Estrogen dictates how thick the endometrial lining builds up during the follicular phase, while progesterone stabilizes it. Variations in hormone levels directly affect how much tissue is shed during menstruation.

2. Fibrinolytic Enzyme Activity
The uterus produces natural fibrinolytic enzymes that regulate blood clotting and how rapidly the lining breaks down and exits the body.

3. Reproductive Age & Stages
Cycle duration naturally fluctuates during adolescence (shortly after menarche) and perimenopause due to changing ovulation patterns.

4. Lifestyle & Biological Factors
Stress levels, Body Mass Index (BMI), nutrition, and physical activity play significant roles in subtle cycle variations.

Clinical Terms to Know:
- Normal Duration: Bleeding lasting between 2 to 8 days.
- Oligomenorrhea: Unusually short or infrequent bleeding (less than 2 days).
- Menorrhagia: Excessive or prolonged bleeding lasting more than 8 days.

When to Consult a Doctor?
While 3 to 7 days is normal, sudden drastic changes in your typical pattern, bleeding for more than 8 days, or experiencing severe pain should be evaluated by a healthcare professional.

Final Thoughts
Every body has its own unique rhythm. Tracking your cycle helps you understand your personal baseline duration rather than comparing yourself to others.""",

      // ===== Artikel 5 =====
      "ins_a5_title": "Detecting Ovulation Using Basal Body Temperature",
      "ins_a5_summary": "A technique for recording your lowest body temperature in the morning to confirm ovulation.",
      "ins_a5_content": """Basal Body Temperature (BBT) is your body's lowest resting temperature, measured right after waking up in the morning, before any physical activity, including getting out of bed.

How to Do It:
Use a basal thermometer (one that is accurate to two decimal places). Take your temperature under the tongue every morning at the same time.

Temperature Chart:
Before ovulation, BBT stays in a lower range (around 36.1°C – 36.4°C). Once ovulation occurs, the progesterone that is released raises your body temperature by 0.2°C – 0.5°C until the cycle ends.""",

      // ===== Artikel 6 =====
      "ins_a6_title": "Main Causes of Irregular Periods",
      "ins_a6_summary": "Factors that trigger slow, overly frequent, or frequently skipped cycles.",
      "ins_a6_content": """A menstrual cycle is considered irregular if it is shorter than 21 days or longer than 35 days several times in a row.

Main Causes:
1. Chronic Stress: Stress raises cortisol levels, which can block signals from the brain to the ovaries.
2. Diet & Strict Dieting: A body low on energy will delay ovulation to conserve calories.
3. Polycystic Ovary Syndrome (PCOS): An androgen imbalance that hinders follicle maturation.
4. Thyroid Disorders: An overactive (hyperthyroid) or underactive (hypothyroid) thyroid gland affects reproductive hormones.""",

      // ===== Artikel 7 =====
      "ins_a7_title": "Delayed Menstruation — Common Causes and What You Can Do",
      "ins_a7_summary": "A delayed period does not automatically mean that something is wrong. Understand the possible causes including stress, weight changes, exercise, and pregnancy.",
      "ins_a7_content": """Introduction
Waiting for your period to arrive can sometimes be stressful, especially when the expected date passes without any signs of menstruation.

A delayed period does not automatically mean that something is wrong. Menstrual cycles can vary naturally, and several factors can influence when bleeding begins.

Stress, changes in weight, intense exercise, pregnancy, hormonal conditions, and certain medications can all affect menstrual timing.

Understanding the possible causes can help you decide what to do next instead of relying on assumptions or worrying about every change in your cycle.

What Does It Mean to Have a Late Period?
A period is considered late when it has not started around the time you expected it to begin.
However, menstrual tracking apps estimate future periods based on previous dates. They cannot predict the exact start date with certainty.
Your cycle may occasionally be shorter or longer than usual. This can happen even when you are generally healthy.

1. Pregnancy
If you have had sex that could result in pregnancy, pregnancy is an important possible cause of a missed period. Home pregnancy tests detect the hormone hCG in urine. Most tests can be used from the first day of a missed period. If you do not know when your period is due, follow the test instructions; testing at least 21 days after the last unprotected sex is a useful general guideline.

2. Stress and Emotional Pressure
Stress can affect the hormonal systems involved in ovulation and menstruation. Period timing may change during particularly stressful periods, such as examinations, major life changes, family difficulties, or prolonged emotional strain.

3. Sudden Changes in Weight or Eating Habits
Significant weight loss, weight gain, or inadequate energy intake can affect the hormones responsible for ovulation. Restrictive eating, skipping meals frequently, or exercising intensely without adequate nutrition may disrupt menstrual cycles.

4. Intense Exercise and Physical Strain
Physical activity supports general health, but very intense exercise combined with insufficient nutrition or inadequate recovery can interfere with normal reproductive hormone function.

5. Hormonal Conditions
Several medical conditions can affect menstrual timing. For example, polycystic ovary syndrome (PCOS) can be associated with irregular or infrequent periods. Thyroid disorders and other hormonal conditions can also disrupt the menstrual cycle.

6. Medications and Contraception
Some hormonal contraceptives can change bleeding patterns. Depending on the method, periods may become lighter, less frequent, irregular, or absent.

7. Adolescence and Perimenopause
Menstrual cycles may be less predictable during the first years after menstruation begins. Hormonal changes during perimenopause can also make periods irregular.

What Should You Do When Your Period Is Late?
Step 1: Check your cycle history
Step 2: Consider a pregnancy test
Step 3: Review recent changes
Step 4: Seek medical advice when needed

When Should You See a Healthcare Professional?
Consider seeking medical advice if:
- You have missed three periods in a row.
- Your cycles have become persistently irregular.
- Your period is late and you have unexplained weight changes or unusual fatigue.
- You have other symptoms that concern you.

Can You Make Your Period Come Faster?
There is no universally safe home remedy that reliably makes a delayed period start. Be cautious with online recommendations involving high doses of vitamins, herbal preparations, or unprescribed hormonal medicines.

Final Thoughts
A late period can have many explanations, and one delayed cycle does not automatically indicate a serious problem.""",

      // ===== Artikel 8 =====
      "ins_a8_title": "Telling Brown Spotting Apart from Menstrual Blood",
      "ins_a8_summary": "Learn the differences in volume, color, and causes of spotting outside your period.",
      "ins_a8_content": """Spotting is light bleeding, usually dark red or brown drops on your underwear that do not require a thick pad.

Causes of Spotting Outside Your Period:
- Implantation Bleeding: Occurs 1–2 weeks after conception when the embryo attaches to the uterus.
- Ovulation Bleeding: A mild hormone surge when the egg is released.
- Contraceptive Effects: The start of using birth control pills or an IUD.""",

      // ===== Artikel 9 =====
      "ins_a9_title": "Heavy Menstrual Bleeding (Menorrhagia) — Signs, Causes, and Treatment",
      "ins_a9_summary": "Bleeding that is unusually heavy, lasts longer than expected, or interferes with everyday activities may indicate a condition that deserves medical attention.",
      "ins_a9_content": """Introduction
Menstrual bleeding varies from person to person. Some people have relatively light periods, while others experience heavier bleeding.

However, bleeding that is unusually heavy, lasts longer than expected, or interferes with everyday activities may indicate a condition that deserves medical attention.

The term menorrhagia has traditionally been used to describe heavy menstrual bleeding. Today, healthcare professionals often use the broader term heavy menstrual bleeding to describe bleeding that significantly affects a person's physical, emotional, social, or practical quality of life.

Heavy periods are not something you should automatically accept as normal, especially when they leave you exhausted or interfere with daily activities. Treatment options are available, and the right approach depends on the underlying cause.

How Can You Recognize Heavy Menstrual Bleeding?
You may be experiencing heavy menstrual bleeding if you notice one or more of the following:
- You need to change your pad or tampon every one to two hours.
- You regularly need to use more than one menstrual product at a time.
- You pass large blood clots.
- Your period lasts longer than seven days.
- Bleeding frequently leaks through your clothes or bedding.
- You avoid activities because you are worried about bleeding.
- You feel unusually tired, weak, or short of breath.

What Causes Heavy Menstrual Bleeding?
1. Hormonal Changes: Changes in ovulation or hormonal balance can affect the pattern and amount of menstrual bleeding.
2. Uterine Fibroids and Polyps: Growths in or around the uterus/uterine lining.
3. Bleeding Disorders: Conditions affecting blood clotting.
4. Certain Medications and Contraceptives: Some medications can affect menstrual bleeding.
5. Other Medical Conditions: Conditions involving the uterus, ovaries, or hormonal system.

Why Is Heavy Bleeding a Health Concern?
Repeated blood loss can lead to iron deficiency and iron-deficiency anemia.
Possible symptoms include persistent fatigue, weakness, dizziness, headaches, pale skin, shortness of breath, and difficulty concentrating.

What Should You Do If Your Period Is Heavy?
1. Track Your Bleeding
2. Pay Attention to Your Energy Levels
3. Eat Iron-Rich Foods
4. Arrange a Medical Appointment

When Is Heavy Bleeding an Emergency?
Seek urgent medical care if you are bleeding heavily and feel faint, have significant dizziness or weakness, experience chest pain or shortness of breath, or soak through a pad/tampon every hour for two consecutive hours.

Final Thoughts
Heavy menstrual bleeding can affect both your physical health and your quality of life, but it is treatable.""",

      // ===== Artikel 10 & 11 =====
      "ins_a10_title": "Relieving Period Discomfort — A Guide to Feeling Better During Your Period",
      "ins_a10_summary": "Several simple self-care practices may help reduce discomfort and make your period easier to manage.",
      "ins_a10_content": """Introduction
      Menstruation is a natural part of the menstrual cycle, but that does not mean it always feels comfortable. For some people, their period comes with abdominal cramps, back pain, bloating, headaches, breast tenderness, fatigue, or changes in mood.
      
      1. Use Heat Therapy to Relax Your Muscles
      Applying warmth to your lower abdomen or lower back is one of the simplest ways to ease menstrual cramps. A heating pad, warm compress, or hot water bottle can help relax the muscles and make cramping feel more manageable.
      
      2. Stay Hydrated Throughout the Day
      Drinking enough water supports your body's normal functions and can help you feel better when you are menstruating.
      
      3. Prioritize Rest and Quality Sleep
      Fatigue is common around menstruation. Try to maintain a consistent sleep schedule and give yourself enough time to rest.
      
      4. Eat Regular, Balanced Meals
      Try to include a combination of carbohydrates, protein, healthy fats, fruits, and vegetables in your meals.
      
      5. Choose Gentle Movement
      Walking, gentle yoga, stretching, and light cycling may help some people feel more comfortable.
      
      6. Create a Personal Period Comfort Kit
      - Your preferred menstrual products.
      - A spare pair of underwear.
      - Pain-relief medication.
      - A reusable heat pack or heat patch.
      - Water and a snack.
      
      7. Track Your Symptoms
      Record when your period begins and ends, how intense your cramps are, and your energy levels.
      
      When Should You Seek Medical Advice?
      Seek medical advice if your pain is severe, gets progressively worse, or interferes with your daily activities.""",

            "ins_a11_title": "Period Cramps Explained — Causes, Relief, and When to Seek Help",
            "ins_a11_summary": "Learn what causes menstrual cramps and which approaches may help make symptoms manageable.",
            "ins_a11_content": """Introduction
      Period cramps can feel like a dull ache, pressure, or tightening in the lower abdomen.
      
      Why Do Period Cramps Happen?
      During menstruation, the uterus contracts to help shed its lining. The body produces natural substances called prostaglandins that contribute to these contractions. Higher prostaglandin activity is associated with stronger uterine contractions (primary dysmenorrhea). Secondary dysmenorrhea is associated with underlying conditions like endometriosis or fibroids.
      
      Practical Relief Options:
      1. Apply Heat to the Lower Abdomen
      2. Try Gentle Exercise and Stretching
      3. Rest and Improve Your Sleep Routine
      4. Consider Pain-Relief Medication Safely (NSAIDs)
      5. Keep a Record of Your Pain
      
      When Are Period Cramps a Warning Sign?
      Seek medical advice if cramps regularly prevent you from attending school or work, if pain is severe/worsening, or if pain occurs outside menstruation.""",

            // ===== Artikel 12 =====
            "ins_a12_title": "Managing Mood Swings Before and During Your Period",
            "ins_a12_summary": "Understand PMS emotional symptoms and discover strategies like sleep protection, stress management, and clear communication to navigate mood changes.",
            "ins_a12_content": """Introduction
      Have you ever felt unusually emotional, irritable, anxious, or tired in the days before your period? These experiences can often be associated with premenstrual syndrome (PMS).
      
      Why Can Your Mood Change Around Your Period?
      Hormonal fluctuations throughout the menstrual cycle may influence the systems involved in mood regulation. Sleep quality, stress, physical discomfort, and personal circumstances also affect how you feel.
      
      Practical Strategies:
      1. Recognize Your Emotional Patterns
      2. Protect Your Sleep
      3. Move Your Body in Ways You Enjoy
      4. Eat Regular, Balanced Meals
      5. Practice Stress-Management Techniques
      6. Communicate Your Needs
      
      When Should You Seek Professional Support?
      If mood symptoms consistently interfere with relationships, academic performance, work, or daily functioning, consider speaking with a healthcare professional (e.g., to evaluate for PMDD).""",

            // ===== Artikel 13 =====
            "ins_a13_title": "Nutrition and Diet Tips for a Healthier Menstrual Cycle",
            "ins_a13_summary": "Focus on building consistent eating habits rich in iron, complex carbs, protein, calcium, and hydration to support your energy and digestion.",
            "ins_a13_content": """Introduction
      Food plays an important role in supporting your overall health throughout the menstrual cycle. A balanced diet can help provide the nutrients your body needs.
      
      1. Include Iron-Rich Foods: Beef, fish, eggs, beans, lentils, tofu, tempeh, spinach. Pair plant iron with vitamin C.
      2. Choose Complex Carbohydrates: Brown rice, oats, whole-grain bread, potatoes.
      3. Get Enough Protein: Eggs, chicken, fish, tofu, tempeh, beans, yogurt.
      4. Include Calcium-Rich Foods: Milk, yogurt, cheese, leafy greens.
      5. Eat Fruits and Vegetables Regularly: Bananas, oranges, guava, spinach, carrots.
      6. Stay Hydrated and Pay Attention to Bloating: Drink water regularly.
      7. Understand Caffeine, Sugar, and Cravings: Aim for balance rather than strict avoidance.
      8. Be Careful with Supplements and Menstrual Diet Trends: Discuss supplements with a qualified professional.
      
      Example of a Balanced Day of Eating:
      - Breakfast: Oatmeal with banana, yogurt, and nuts.
      - Lunch: Rice, grilled fish or tempeh, and green vegetables.
      - Snack: Guava or an orange with a handful of nuts.
      - Dinner: Chicken, tofu, or beans with vegetables and rice or potatoes.""",

            // ===== Artikel 14 =====
            "ins_a14_title": "Exercises and Stretches to Help You Feel Better During Your Period",
            "ins_a14_summary": "Discover low-impact movements like walking, Child's Pose, Cat-Cow, and pelvic tilts to relieve muscle stiffness and pelvic tension.",
            "ins_a14_content": """Introduction
      Gentle physical activity can help some people manage menstrual discomfort and improve their mood.
      
      1. Walking: A Simple Way to Stay Active (Start with 5-10 minutes at an easy pace).
      2. Child's Pose: Kneel, lower upper body forward onto a mat, extend arms, and breathe slowly.
      3. Cat-Cow Stretch: On hands and knees, gently arch back on inhale and round back on exhale.
      4. Knees-to-Chest Stretch: Lie on back and draw knees gently toward chest for 15-30 seconds.
      5. Gentle Seated Forward Fold: Sit with extended legs and lean forward from your hips.
      6. Pelvic Tilts: Lie on back with knees bent and gently tilt pelvis to press lower back toward the floor.
      7. Try Low-Impact Cardio: Swimming or stationary cycling at a comfortable intensity.
      
      A Gentle 10-Minute Period Movement Routine:
      1. Gentle walking or marching (2 min warm-up)
      2. Cat-Cow Stretch (2 min)
      3. Child's Pose (2 min)
      4. Knees-to-Chest Stretch (2 min)
      5. Slow breathing and rest (2 min)""",

      'palette_lavender_name': 'Lavender',
      'palette_lavender_subtitle': 'Soft purple and pink',

      'palette_lunary_name': 'Lunary',
      'palette_lunary_subtitle': 'Pink & Purple',
      'palette_sunset_name': 'Sunset',
      'palette_sunset_subtitle': 'Red & Orange',
      'palette_ocean_name': 'Ocean',
      'palette_ocean_subtitle': 'Blue & Green',

      'rep_cycle_length': 'Cycle length',
      'rep_cycle_length_sub':
      'Days from the first day of one period to the first day of the next',
      'rep_cycle_empty':
      'Log at least two periods in the Calendar to see your cycle length.',
      'rep_period_length': 'Period length',
      'rep_period_length_sub': 'How many days each period lasted',
      'rep_period_empty':
      'Complete a period in the Calendar to see how long it lasts.',
      'rep_average': 'Average',
      'rep_shortest': 'Shortest',
      'rep_longest': 'Longest',
      'rep_n_days': '{n} days',
      'rep_disclaimer':
      'These charts are based on the periods you logged. Lunary is a tracking tool, not a medical device.',

      'charts_reports': 'Charts & reports',
      'rep_avg_cycles': 'Average {avg} days · {n} cycles',
      'rep_log_two': 'Log at least 2 periods in the Calendar',

      'trk_saved': 'Saved.',
      'trk_deleted': 'Entry deleted.',
      'trk_add_water': 'Add water',
      'trk_add_entry': 'Add entry',
      'trk_add_item': 'Add {item}',
      'trk_tip':
      'Tip: set a daily reminder in Profile > Reminders so you never forget to log.',
      'trk_empty': 'No entries yet. Tap the button below to log your first one.',
      'trk_empty_range': 'No entries in the last {n} days.',
      'trk_dashed': 'Dashed line = predicted ovulation day',
      'trk_latest': 'Latest',
      'trk_highest': 'Highest',
      'trk_history': 'History',
      'trk_nothing': 'Nothing logged yet.',
      'trk_water_note': "The amount is added to that day's total.",
      'trk_err_number': 'Please enter a number.',
      'trk_err_range': 'Please enter a value between {min} and {max}.',
      'trk_amount': 'Amount',
      'trk_value': 'Value',
      'trk_save': 'Save',

      'ct_screen_title': 'Cycle type',
      'ct_log_action': 'Log your period in Calendar',
      'ct_label_short': 'Short',
      'ct_label_long': 'Long',
      'ct_label_typical': 'Typical',
      'ct_label_regular': 'Regular',
      'ct_label_irregular': 'Irregular',
      'ct_label_not_enough': 'Not enough data',
      'ct_cl_none_desc':
      'Log at least two periods in the Calendar, or fill in your cycle length in Cycle and ovulation.',
      'ct_cl_short_desc':
      'Your cycle averages {v} days, shorter than 21 days. Periods come more often than usual.',
      'ct_cl_long_desc':
      'Your cycle averages {v} days, longer than 35 days. Periods come less often than usual.',
      'ct_cl_typ_desc':
      'Your cycle averages {v} days, within the common 21 to 35 day range.',
      'ct_regularity': 'Regularity',
      'ct_reg_ok_one':
      'Your cycles differ by only {n} day, so predictions should be fairly reliable.',
      'ct_reg_ok_many':
      'Your cycles differ by only {n} days, so predictions should be fairly reliable.',
      'ct_reg_irr_desc':
      'Your cycles differ by {n} days. Treat predictions as estimates and keep logging every period.',
      'ct_reg_told_desc':
      'You told us your cycle is irregular. Treat predictions as estimates and keep logging.',
      'ct_reg_none_desc':
      'Lunary needs at least 3 logged cycles to tell how regular your cycle is.',
      'ct_period_duration': 'Period duration',
      'ct_pd_none_desc':
      'Complete a period in the Calendar, or fill in your period length in Cycle and ovulation.',
      'ct_pd_short_desc':
      'Your period averages {v} days, shorter than the common 3 to 7 days.',
      'ct_pd_long_desc':
      'Your period averages {v} days, longer than the common 3 to 7 days.',
      'ct_pd_typ_desc':
      'Your period averages {v} days, within the common 3 to 7 day range.',
      'ct_src_cycles_one': 'Based on {n} logged cycle',
      'ct_src_cycles_many': 'Based on {n} logged cycles',
      'ct_src_survey': 'Based on your survey / cycle settings',
      'ct_head_none': 'Your cycle type will show up here',
      'ct_sub_none': 'Log your periods in the Calendar to get started.',
      'ct_head_good': 'Your cycle looks typical',
      'ct_sub_good_more':
      'Everything we can measure is within the common range. Log more cycles for a fuller picture.',
      'ct_sub_good': 'Everything is within the common range.',
      'ct_head_var': 'Your cycle has some variations',
      'ct_sub_var':
      'Variations are common. Keep logging so Lunary can learn your pattern.',
      'ct_disclaimer':
      'This is general information based on what you logged, not a diagnosis. If your cycle changes suddenly, bleeding is very heavy, or pain is severe, talk to a doctor.',
      'ct_typical_range': 'Typical: {a} to {b} days',
      'ct_guide_title': 'Know the types',
      'ct_guide_sub': 'Quick guide to the terms above',
      'ct_g1_t': 'Typical cycle',
      'ct_g1_d': '21 to 35 days between the first day of one period and the next.',
      'ct_g2_t': 'Short cycle',
      'ct_g2_d': 'Under 21 days. Can happen in adolescence or with hormonal changes.',
      'ct_g3_t': 'Long cycle',
      'ct_g3_d':
      'Over 35 days. Stress, weight changes, PCOS, or thyroid issues can be factors.',
      'ct_g4_t': 'Irregular cycle',
      'ct_g4_d': 'Cycle length varies by more than about 7 days from month to month.',
      'ct_g5_t': 'Short period',
      'ct_g5_d':
      'Bleeding for less than 3 days. Often harmless, but mention it to a doctor if it is new for you.',
      'ct_g6_t': 'Long period',
      'ct_g6_d':
      'Bleeding for more than 7 days. Worth checking with a doctor if it happens repeatedly.',

      'tracker_temperature': 'Temperature (BBT)',
      'tracker_weight': 'Weight',
      'tracker_water': 'Water',
      'tracker_sleep': 'Sleep',

      'mshort_1': 'Jan', 'mshort_2': 'Feb', 'mshort_3': 'Mar',
      'mshort_4': 'Apr', 'mshort_5': 'May', 'mshort_6': 'Jun',
      'mshort_7': 'Jul', 'mshort_8': 'Aug', 'mshort_9': 'Sep',
      'mshort_10': 'Oct', 'mshort_11': 'Nov', 'mshort_12': 'Dec',

      'tracker_water_sub': 'How much you drink each day',

      'art_min_read': '{n} min read',
      'art_read_next': 'Read Next',
      'art_disclaimer':
      'This is general information, not medical advice. If symptoms persist or feel severe, talk to a doctor.',

      'ai_subtitle': 'Cycle education • not medical advice',
      'ai_hint': 'Ask Lunary AI...',
      'ai_welcome':
      "Hi {name}! I'm Lunary AI 🌙\n\nAsk me anything about your cycle, symptoms, nutrition, or mood. Tap a suggestion below to get started.",
      'ai_sug_phase': 'What phase am I in?',
      'ai_sug_next': 'When is my next period?',
      'ai_sug_fertile': 'Am I fertile now?',
      'ai_sug_cramps': 'How to relieve cramps?',
      'ai_sug_food': 'Foods for my phase',
      'ai_sug_mood': 'Help with mood swings',

      'ai_tip_period': 'Rest when you need to, stay warm, and eat iron-rich foods like spinach and lentils.',
      'ai_tip_follicular': 'Your energy is rising. It is a great time for workouts and starting new things.',
      'ai_tip_fertile': 'You are in your fertile window, and your energy is usually at its peak.',
      'ai_tip_luteal': 'Progesterone is higher now. Prioritize sleep, magnesium-rich snacks, and gentle exercise.',
      'ai_tip_none': 'Log your period in the Calendar tab so I can personalize my answers.',

      'ai_phase_nodata': "I don't have any cycle data yet. Log your period in the Calendar tab and I'll tell you exactly which phase you're in.",
      'ai_phase_now': "Right now you're in the {phase}, on day {day} of your cycle.\n\n{tip}",
      'ai_next_nodata': "I can't predict your next period yet. Log your last period in the Calendar tab first.",
      'ai_next_today': 'Your next period is expected today. Keep supplies handy and take it easy 💜',
      'ai_next_in_one': 'Your next period is predicted in about {n} day. Predictions get more accurate the more cycles you log.',
      'ai_next_in_many': 'Your next period is predicted in about {n} days. Predictions get more accurate the more cycles you log.',
      'ai_fertile_nodata': 'Log your period first, then I can estimate your fertile window.',
      'ai_fertile_yes': "Yes, you're in your fertile window right now, so the chance of getting pregnant is high. Ovulation is usually around the middle of the window.",
      'ai_fertile_no': "You're in the {phase}, so the chance of getting pregnant is low right now. Remember this is only an estimate, not a contraceptive method.",
      'ai_cramps':
      "To ease period cramps you can try:\n\n• A warm compress on your lower belly for 15–20 minutes\n• Warm ginger or chamomile tea\n• Gentle stretches like Child's Pose or Cat-Cow\n• Staying hydrated\n\nIf the pain is severe or stops you from doing daily activities, please see a doctor.",
      'ai_food_period': 'During your period, focus on iron: spinach, lean meat, lentils, and eggs. Pair them with vitamin C (oranges, tomatoes) to help absorption.',
      'ai_food_follicular': 'In the follicular phase, go for fresh vegetables, whole grains, and fermented foods to support rising estrogen.',
      'ai_food_fertile': 'Around ovulation, light and fiber-rich meals work well: leafy greens, berries, nuts, and plenty of water.',
      'ai_food_luteal': 'In the luteal phase, magnesium helps: dark chocolate, bananas, avocado, and nuts. Cut back on caffeine and sugar to ease PMS.',
      'ai_food_none': 'A balanced plate with iron, magnesium, and omega-3 (salmon, chia seeds) supports your cycle. Log your period and I can tailor this to your phase.',
      'ai_mood':
      "Hormone shifts can really affect your mood, and what you feel is valid 💜\n\n• Take a 20-minute walk to boost endorphins\n• Limit caffeine and sugar\n• Aim for 7–8 hours of sleep\n• Journal or talk to someone you trust\n\nIf low mood lasts for weeks, consider talking to a professional.",
      'ai_exercise':
      'Match your workout to your phase:\n\n• Period: gentle yoga or walking\n• Follicular: strength training and cardio\n• Fertile: high-energy workouts\n• Luteal: pilates, swimming, or light cardio\n\nRight now ({phase}): {tip}',
      'ai_sleep': 'Feeling tired is common, especially during your period and the late luteal phase. Keep a regular sleep schedule, avoid screens before bed, and eat iron-rich foods. If you feel extremely exhausted, a doctor can check for iron deficiency.',
      'ai_hello': "Hi {name}! 🌙 I'm here whenever you need me. Ask me about your phase, period prediction, cramps, food, or mood.",
      'ai_fallback': "That's a good question! I'm still learning, so my answers are simulated for now. Try asking about your phase, next period, fertile window, cramps, nutrition, or mood.",

      'ob_welcome': 'Nice to meet you!',
      'ob_welcome_name': 'Nice to meet you, {name}!',
      'ob_welcome_sub': "Let's personalize Lunary for your cycle.",
      'ob_year_title': 'Log your year of birth to make the predictions better',
      'ob_next': 'Next',
      'ob_skip': 'Skip',
      'ob_continue': 'Continue',
      'ob_goals_title': 'What can we help you do?',
      'ob_goals_sub': "Choose as many as you'd like.",
      'ob_goal_get_pregnant': 'Get pregnant',
      'ob_goal_already_pregnant': "I'm already pregnant",
      'ob_goal_track_period': 'Track my period',
      'ob_goal_wellbeing': 'Charge my well-being',
      'ob_goal_weight': 'Manage my weight',
      'ob_goal_sex_life': 'Enhance my sex life',
      'ob_goal_discharge': 'Decode my discharge',
      'ob_goal_contraception': 'Explore contraception',
      'ob_ready_text': 'Ready to start prioritizing your health with Lunary?',
      'ob_ready_btn': "I'm ready",
      'ob_feel_sub': 'Your cycle can impact how you feel.',
      'ob_feel_title': 'How do you feel today?',
      'ob_feel_title_name': '{name}, how do you feel today?',
      'ob_select_symptoms': 'Select your symptoms',
      'ob_sym_cramps': 'Cramps',
      'ob_sym_fatigue': 'Fatigue',
      'ob_sym_bloating': 'Bloating',
      'ob_sym_tender_breasts': 'Tender breasts',
      'ob_sym_backache': 'Backache',
      'ob_sym_none': 'None of these',
      'ob_height_title': 'How tall are you?',
      'ob_height_sub': 'Adding your height helps us improve your cycle predictions.',
      'ob_weight_title': 'How much do you weigh?',
      'ob_weight_sub': 'Your weight helps us personalize your insights. You can change it anytime.',
      'ob_metric': 'Metric (cm, kg)',
      'ob_imperial': 'Imperial (ft, lb)',
      'ob_commit_title': "Let's make Lunary work for you",
      'ob_commit_sub': 'Understand your cycle, know your body better and be ready for anything.',
      'ob_commit_hint': 'Tap and hold on the Lunary logo to commit.',
      'ob_commit_welcome': 'Welcome to Lunary!',
      'sv_date_title': 'When did your last period start?',
      'sv_date_sub': 'Select the first day of your most recent period.',
      'sv_no_date': 'No date selected yet',
      'sv_selected': 'Selected: {date}',
      'sv_date_hint': 'A rough date is fine. You can correct it anytime in the Calendar tab.',
      'sv_finish': 'Finish',
      'sv_dont_remember': "I don't remember",
      'sv_not_sure': "I'm not sure",
      'sv_irregular': 'My cycle is irregular',
      'sv_cat_shorter': 'Shorter',
      'sv_cat_typical': 'Typical',
      'sv_cat_longer': 'Longer',
      'sv_range': '{a}–{b} days',
      'sv_range_plus': '{a}+ days',
      'sv_n_day': '{n} day',
      'sv_p_title': 'How long does your period usually last?',
      'sv_p_sub': 'Pick the option closest to you, then fine-tune the number below.',
      'sv_p_tip': 'Most periods last between 3 and 7 days. A bit shorter or longer is okay too.',
      'sv_p_warn': 'Bleeding for more than 8 days is worth mentioning to a doctor.',
      'sv_c_title': 'How long is your menstrual cycle?',
      'sv_c_sub': 'Count from the first day of one period to the first day of the next.',
      'sv_c_tip': "A typical cycle is 25 to 35 days. Not sure? Tap \"I'm not sure\" and Lunary will learn from your logs.",
      'sv_c_warn': 'Cycles shorter than 21 or longer than 35 days can still be normal for you, but mention it to a doctor if it keeps happening.',

      'au_login_title': 'Login',
      'au_login_btn': 'Log In',
      'au_signup': 'Sign Up',
      'au_email': 'Email',
      'au_password': 'Password',
      'au_email_hint': 'Enter your email',
      'au_password_hint': 'Enter your password',
      'au_forgot': 'Forgot password?',
      'au_or_continue': 'or continue with',
      'au_no_account': "Don't have an account?",
      'au_have_account': 'Already have an account?',
      'au_name': 'Name',
      'au_name_hint': 'Enter your name',
      'au_create_pw_hint': 'Create a password',
      'au_confirm_pw': 'Confirm Password',
      'au_confirm_pw_hint': 'Confirm your password',
      'au_err_fill': 'Please fill in all fields!',
      'au_err_email': 'Please enter a valid email address',
      'au_err_email_fmt': 'Invalid email format',
      'au_err_name_len': 'Name must be at least 3 characters',
      'au_err_pw_len': 'Password must be at least 6 characters',
      'au_err_pw_match': 'Passwords do not match!',
      'au_reset_title': 'Reset password',
      'au_reset_body': 'Enter your email and we will send you a link to reset your password.',
      'au_send_link': 'Send link',
      'au_reset_sent': 'If that email is registered, a reset link has been sent. Check your inbox and spam folder.',
      'au_coming_soon': '{provider} login is coming soon',

      'tracker_temperature_sub': 'Your basal body temperature over time',
      'tracker_weight_sub': 'Your weight over time',
      'tracker_sleep_sub': 'Hours of sleep each night',

      "ai_typing": "Lunary AI is typing...",
      "ai_error": "Sorry, something went wrong. Please try again.",
      "ai_disclaimer": "Lunary AI gives general information, not medical advice. See a healthcare professional for health concerns.",
    },
    'id': {
      'nav_cycle': 'Siklus',
      'nav_calendar': 'Kalender',
      'nav_lunary_ai': 'Lunary AI',
      'nav_insights': 'Wawasan',
      'nav_profile': 'Profil',

      'guest': 'Tamu',
      'day_n': 'Hari ke-{n}',
      'see_all': 'Lihat Semua',
      'maybe_later': 'Nanti Saja',

      'phase_none': 'Belum Ada Data',
      'phase_period': 'Haid',
      'phase_follicular': 'Fase Folikuler',
      'phase_fertile': 'Masa Subur',
      'phase_luteal': 'Fase Luteal',
      'chance_none': 'Catat haidmu di Kalender',
      'chance_high': 'peluang hamil tinggi',
      'chance_low': 'peluang hamil rendah',

      'hi_name': 'Hai, {name}',
      'no_data_yet': 'Belum ada data',
      'articles_tips': 'Artikel & Tips untukmu',

      'period_tracker': 'Pelacak Haid',
      'understand_cycle': 'Pahami siklusmu',
      'cant_log_future': 'Tidak bisa mencatat tanggal di masa depan',
      'marked_period': 'Ditandai sebagai haid',
      'toggle_period': 'Ubah status haid',
      'log_period': 'Catat Haid',
      'period_on': 'Haid (Aktif)',
      'cycle_status': 'Status Siklus',
      'days_to_next_period': 'hari menuju haid berikutnya',
      'days_to_ovulation': 'hari menuju ovulasi',

      'legend_period': 'Haid',
      'legend_predicted': 'Prediksi',
      'legend_fertile': 'Subur',
      'legend_ovulation': 'Ovulasi',

      'settings_title': 'Pengaturan aplikasi',
      'theme': 'Tema',
      'theme_subtitle': 'Pilih warna yang dipakai Lunary di seluruh aplikasi',
      'preview': 'Pratinjau',
      'saved_on_device': 'Pilihanmu disimpan di perangkat ini.',
      'language': 'Bahasa',
      'language_subtitle': 'Pilih bahasa yang dipakai di seluruh aplikasi',

      'limited_access': 'Akses Terbatas',
      'limited_access_body':
      'Fitur ini membutuhkan akun agar data kesehatanmu tersimpan aman di cloud.',
      'login_register': 'Masuk / Daftar',

      'month_1': 'Januari', 'month_2': 'Februari', 'month_3': 'Maret',
      'month_4': 'April', 'month_5': 'Mei', 'month_6': 'Juni',
      'month_7': 'Juli', 'month_8': 'Agustus', 'month_9': 'September',
      'month_10': 'Oktober', 'month_11': 'November', 'month_12': 'Desember',

      'there': 'Kamu',
      'popup_title': 'Catat Gejalamu Hari Ini?',
      'popup_body': 'Mencatat kondisi tubuhmu secara rutin membantu Lunary AI memberikan prediksi siklus yang lebih akurat.',
      'log_now': 'Catat Sekarang',

      'art1_category': 'Tips Kesehatan',
      'art1_title': 'Cara Menjaga Mood & Energi di Fase Folikular',
      'art1_summary': 'Pelajari nutrisi & olahraga ringan yang tepat...',
      'art1_content': 'Fase folikular dimulai pada hari pertama menstruasi dan berlangsung hingga ovulasi. Saat estrogen meningkat, banyak orang merasa lebih berenergi, lebih fokus, dan mood lebih cerah.\n\nManfaatkan Energimu\nIni waktu yang tepat untuk memulai proyek baru, mencoba olahraga yang lebih menantang, dan bersosialisasi. Tubuhmu pulih lebih cepat di fase ini, sehingga latihan kekuatan dan kardio terasa lebih ringan.\n\nTips Nutrisi\n- Konsumsi makanan kaya zat besi seperti bayam, daging sapi tanpa lemak, dan lentil untuk mengganti yang hilang saat menstruasi.\n- Tambahkan sayuran segar, makanan fermentasi, dan biji-bijian utuh untuk mendukung kenaikan estrogen.\n- Tetap terhidrasi sepanjang hari.\n\nIde Olahraga Ringan\nJalan cepat, bersepeda, berenang, dan yoga flow adalah pilihan yang baik. Dengarkan tubuhmu dan istirahatlah saat perlu.',

      'art2_category': 'Nutrisi',
      'art2_title': 'Makanan Kaya Zat Besi untuk Menambah Stamina',
      'art2_summary': 'Rekomendasi menu sehat harian terbaik...',
      'art2_content': 'Zat besi penting untuk membentuk sel darah merah yang membawa oksigen ke seluruh tubuh. Saat menstruasi, kamu kehilangan zat besi lewat darah, sehingga bisa terasa lelah, pusing, atau lemas.\n\nSumber Zat Besi Terbaik\n- Bayam, kale, dan sayuran hijau lainnya\n- Daging merah tanpa lemak, ayam, dan hati\n- Lentil, buncis, dan kacang merah\n- Tahu, tempe, dan biji labu\n- Telur dan sereal yang diperkaya\n\nTingkatkan Penyerapan\nPadukan makanan kaya zat besi dengan vitamin C seperti jeruk, stroberi, tomat, atau paprika. Hindari minum teh atau kopi saat makan karena dapat menurunkan penyerapan zat besi.\n\nJika kamu sering merasa sangat lelah atau tampak pucat, konsultasikan ke dokter untuk memeriksa kemungkinan kekurangan zat besi.',

      'art3_category': 'Olahraga',
      'art3_title': 'Pose Yoga Lembut untuk Siklusmu',
      'art3_summary': 'Peregangan aman untuk merilekskan otot...',
      'art3_content': "Gerakan lembut melancarkan aliran darah di area panggul dan bisa meredakan kram, kembung, dan ketegangan tanpa membebani tubuh.\n\n1. Child's Pose (Balasana)\nDuduk di atas tumit lalu turunkan dada ke arah lantai dengan tangan terentang ke depan. Pose ini meregangkan punggung bawah dan merilekskan pinggul.\n\n2. Cat-Cow Pose\nDalam posisi merangkak, bergantian lengkungkan dan bulatkan punggung. Gerakan ini melenturkan tulang belakang dan memijat otot perut dengan lembut.\n\n3. Reclining Butterfly Pose\nBerbaring telentang, temukan telapak kaki, lalu biarkan lutut terbuka ke samping. Pose ini membuka pinggul dan menenangkan sistem saraf.\n\n4. Legs-Up-the-Wall Pose\nSandarkan kaki ke dinding selama 5–10 menit untuk meredakan rasa berat dan pegal punggung bawah.\n\nTahan setiap pose selama 5–8 tarikan napas pelan, dan berhenti jika terasa sakit.",

      'cancel': 'Batal', 'delete': 'Hapus', 'confirm': 'Konfirmasi', 'got_it': 'Mengerti',
      'done': 'Selesai', 'allow': 'Izinkan', 'not_now': 'Nanti saja', 'log_out': 'Keluar',
      'edit': 'Ubah', 'change': 'Ganti', 'off': 'Mati', 'select': 'Pilih',

      'pf_photo_updated': 'Foto profil berhasil diperbarui!',
      'pf_photo_failed': 'Gagal memilih gambar: {error}',
      'pf_photo_removed': 'Foto profil dihapus.',
      'pf_delete_photo_title': 'Hapus foto profil',
      'pf_delete_photo_body': 'Yakin ingin menghapus foto profilmu?',
      'pf_add_photo': 'Tambah foto profil',
      'pf_photo': 'Foto profil',
      'pf_change_photo': 'Ganti foto profil',
      'pf_take_photo': 'Ambil foto',
      'pf_choose_gallery': 'Pilih dari galeri',
      'pf_add_photo_link': 'Tambah Foto Profil',
      'pf_change_picture': 'Ganti Foto Profil',

      'pf_err_name': 'Nama tidak boleh kosong',
      'pf_err_email': 'Masukkan alamat email yang valid',
      'pf_err_height': 'Masukkan tinggi badan yang valid',
      'pf_err_weight': 'Masukkan berat badan yang valid',
      'pf_updated': 'Profil berhasil diperbarui!',

      'pf_logout_body': 'Yakin ingin keluar? Datamu tetap tersimpan di perangkat ini.',
      'pf_confirm_pw': 'Konfirmasi kata sandimu',
      'pf_enter_pw': 'Masukkan kata sandimu',
      'pf_delete_account_title': 'Hapus Akunku',
      'pf_delete_account_body': 'Yakin? Semua data siklus haid dan riwayat kesehatanmu akan dihapus permanen.',
      'pf_account_deleted': 'Akun berhasil dihapus.',

      'pf_privacy_sheet_title': 'Cara Lunary melindungi privasimu',
      'pf_privacy_sheet_intro': 'Data siklus dan kesehatanmu bersifat pribadi. Begini cara kami menjaganya tetap aman dan di bawah kendalimu.',
      'pf_pp1_t': 'Kami tidak pernah menjual datamu',
      'pf_pp1_d': 'Informasi pribadi dan kesehatanmu tidak pernah dijual ke pengiklan atau pihak ketiga.',
      'pf_pp2_t': 'Datamu tetap di perangkatmu',
      'pf_pp2_d': 'Data siklus yang kamu catat disimpan di perangkat ini, dan keluar dari akun tidak menghapusnya.',
      'pf_pp3_t': 'Kamu yang mengendalikan',
      'pf_pp3_d': 'Pilih izin opsional yang kamu berikan di Kelola persetujuanmu, dan ubah kapan saja.',
      'pf_pp4_t': 'Hapus kapan saja',
      'pf_pp4_d': 'Saat kamu menghapus akun, profil dan semua data siklus serta kesehatan yang tercatat dihapus permanen.',
      'pf_pp5_t': 'Notifikasi keamanan',
      'pf_pp5_d': 'Kami memberi tahu lewat email tentang aktivitas yang berpotensi mencurigakan pada akunmu.',
      'pf_pp6_t': 'Hanya yang kami butuhkan',
      'pf_pp6_d': 'Kami hanya meminta informasi yang diperlukan untuk melacak siklusmu dan membuat prediksi berguna.',

      'pf_consent_title': 'Kelola persetujuanmu',
      'pf_consent_intro': 'Pilih bagaimana Lunary boleh menggunakan informasimu. Kamu bisa mengubah pilihan ini kapan saja.',
      'pf_c1_t': 'Data siklus & kesehatan',
      'pf_c1_d': 'Diperlukan untuk mencatat haid dan menghitung prediksi. Wajib untuk memakai Lunary.',
      'pf_c2_t': 'Analitik & peningkatan aplikasi',
      'pf_c2_d': 'Bagikan informasi penggunaan anonim untuk membantu kami memperbaiki bug dan meningkatkan aplikasi.',
      'pf_c3_t': 'Wawasan yang dipersonalisasi',
      'pf_c3_d': 'Gunakan data yang kamu catat untuk memberi tips dan wawasan yang sesuai siklusmu.',
      'pf_c4_t': 'Pembaruan produk & penawaran',
      'pf_c4_d': 'Terima kabar tentang fitur baru dan pembaruan dari Lunary.',
      'pf_withdraw_all': 'Cabut semua persetujuan opsional',
      'pf_withdrawn': 'Persetujuan opsional dicabut.',
      'pf_consent_saved': 'Preferensi persetujuan disimpan.',

      'pf_charts_reports': 'Grafik & laporan',
      'pf_cycle_ovulation': 'Siklus dan ovulasi',
      'pf_cycle_type': 'Tipe siklus',
      'pf_reminders': 'Pengingat',
      'pf_privacy_settings': 'Pengaturan privasi',
      'pf_help_center': 'Pusat Bantuan',
      'pf_protected_title': 'Datamu terlindungi',
      'pf_protected_body': 'Privasimu adalah prioritas utama kami. Datamu tidak akan pernah dijual dan bisa dihapus kapan saja.',
      'pf_learn_more': 'Pelajari selengkapnya',
      'pf_edit_info': 'Ubah info',
      'pf_complete_profile': 'Lengkapi profilmu untuk mendapatkan wawasan yang lebih akurat.',
      'pf_login_title': 'Masuk',
      'pf_login_body': 'Masuk atau buat akun untuk mencadangkan data siklusmu dan menikmati semua fitur.',
      'pf_login_signup': 'Masuk / Daftar',

      'pf_edit_profile': 'Ubah Profil',
      'pf_full_name': 'Nama Lengkap',
      'pf_email': 'Email',
      'pf_dob': 'Tanggal Lahir',
      'pf_dob_hint': 'Pilih Tanggal Lahir',
      'pf_gender': 'Jenis Kelamin',
      'pf_gender_hint': 'Pilih Jenis Kelamin',
      'gender_female': 'Perempuan', 'gender_male': 'Laki-laki', 'gender_other': 'Lainnya', 'gender_na': 'Tidak ingin menyebutkan',
      'pf_metric': 'Sistem metrik (kg, cm)',
      'pf_using_metric': 'Memakai kg dan cm',
      'pf_using_imperial': 'Memakai lb dan in',
      'pf_height': 'Tinggi Badan',
      'pf_weight': 'Berat Badan',
      'pf_eg': 'mis. {v}',
      'pf_save_changes': 'Simpan Perubahan',

      'pf_notif_blocked': 'Notifikasi diblokir. Izinkan di pengaturan ponselmu.',
      'pf_alarm_needed': 'Izinkan "Alarm & pengingat" untuk Lunary, lalu kembali ke sini.',
      'pf_rem_set': '{title} diatur pukul {time}',
      'pf_rem_off': '{title} dimatikan',
      'pf_rem_fail': 'Tidak bisa mengatur alarm. Periksa izin alarm.',
      'pf_alarm_title': 'Izinkan Lunary memakai alarm?',
      'pf_alarm_body': 'Lunary butuh izin untuk mengirim notifikasi dan mengatur alarm agar pengingatmu berbunyi sesuai waktu yang kamu pilih.',
      'rem_sec_med': 'Obat & kontrasepsi',
      'rem_sec_life': 'Gaya hidup',
      'rem_pill_title': 'Pil kontrasepsi', 'rem_pill_body': 'Waktunya minum pilmu.',
      'rem_weight_title': 'Catat berat badan', 'rem_weight_body': 'Waktunya mencatat berat badanmu.',
      'rem_sleep_title': 'Catat waktu tidur', 'rem_sleep_body': 'Jangan lupa mencatat waktu tidurmu.',
      'rem_water_title': 'Minum air', 'rem_water_body': 'Tetap terhidrasi! Waktunya minum segelas air.',
      'rem_temp_title': 'Catat suhu', 'rem_temp_body': 'Ukur dan catat suhu basal tubuhmu.',

      'pf_cycle_length': 'Panjang siklus (hari)',
      'pf_period_length': 'Lama haid (hari)',
      'pf_cycle_len_desc': 'Aplikasi memprediksi berdasarkan pengaturan panjang siklus dan lama haidmu. Namun, jika kamu rutin mencatat haid, prediksi akan mengikuti data yang sudah kamu catat.',
      'pf_pregnancy_chance': 'Peluang hamil',
      'pf_pregnancy_desc': 'Jika dimatikan, hanya hari ovulasimu yang ditampilkan.',
      'pf_luteal': 'Fase luteal (hari)',
      'pf_luteal_desc': 'Fase luteal adalah waktu antara ovulasi dan awal haid berikutnya. Jika kamu tahu panjang fase lutealmu, masukkan untuk prediksi ovulasi yang lebih akurat.',
      'pf_show_cycle_days': 'Tampilkan hari siklus',
      'pf_show_cycle_days_desc': 'Hari siklus (hari ke-1, 2, 3, dst.) akan ditampilkan tepat di atas tanggal kalender.',

      'pf_privacy_title': 'Pengaturan Privasi',
      'pf_general': 'Umum',
      'pf_about_privacy': 'Tentang privasi Lunary',
      'pf_about_privacy_sub': 'Lihat bagaimana Lunary menjaga datamu tetap aman.',
      'pf_my_privacy': 'Privasiku',
      'pf_manage_consent_sub': 'Pilih dan kendalikan opsi privasimu.',
      'pf_always_active': 'SELALU AKTIF',
      'pf_security_notif': 'Notifikasi keamanan',
      'pf_security_notif_body': 'Kamu akan otomatis menerima notifikasi tentang aktivitas yang berpotensi mencurigakan pada akunmu.',
      'pf_security_notif_note': 'Notifikasi keamanan akan dikirim ke email yang terhubung dengan akun Lunary-mu.',
      'pf_delete_my_account': 'Hapus akunku',
      'pf_delete_my_account_sub': 'Hapus akun dan semua datamu secara permanen.',

      'pf_how_help': 'Ada yang bisa kami bantu?',
      'pf_search_help': 'Cari topik bantuan...',
      'pf_no_topics': 'Topik bantuan tidak ditemukan.',
      'pf_ask_ai_instead': 'Tanya Lunary AI saja',
      'pf_still_help': 'Masih butuh bantuan?',
      'pf_still_help_body': 'Tidak menemukan jawabanmu? Tanya Lunary AI dan dapatkan bantuan langsung.',
      'pf_ask_ai': 'Tanya Lunary AI',

      'faq_cat_start': 'Memulai',
      'faq_start_1_q': 'Bagaimana cara mendaftar akun?',
      'faq_start_1_a': 'Buka tab Profil, ketuk "Masuk / Daftar", lalu pilih Daftar dan isi nama, email, dan kata sandimu.',
      'faq_start_2_q': 'Apakah aku perlu akun untuk memakai Lunary?',
      'faq_start_2_a': 'Kamu bisa menjelajahi aplikasi tanpa akun. Dengan masuk, profil dan data siklusmu terhubung ke akunmu.',
      'faq_start_3_q': 'Bagaimana cara melacak siklus haidku?',
      'faq_start_3_a': 'Buka tab Kalender, pilih tanggal haid dimulai, lalu ketuk "Catat Haid". Prediksi siklusmu akan diperbarui otomatis.',
      'faq_start_4_q': 'Aku salah mencatat tanggal. Bagaimana memperbaikinya?',
      'faq_start_4_a': 'Ketuk hari pertama haid yang tercatat untuk menghapusnya, atau ketuk tanggal mulai yang benar untuk menggantinya.',

      'faq_cat_cycle': 'Siklus & Prediksi',
      'faq_cycle_1_q': 'Bagaimana Lunary memprediksi haid berikutnya?',
      'faq_cycle_1_a': 'Lunary melihat tanggal haid yang sudah kamu catat dan menghitung rata-rata panjang siklusmu untuk memperkirakan haid berikutnya.',
      'faq_cycle_2_q': 'Kenapa prediksiku kurang akurat?',
      'faq_cycle_2_a': 'Prediksi makin akurat seiring banyaknya siklus yang kamu catat. Stres, sakit, bepergian, dan perubahan hormon juga bisa menggeser siklusmu.',
      'faq_cycle_3_q': 'Apa itu masa subur dan hari ovulasi?',
      'faq_cycle_3_a': 'Ovulasi biasanya terjadi sekitar 12 sampai 16 hari sebelum haid berikutnya. Masa subur adalah beberapa hari sebelum dan saat ovulasi.',
      'faq_cycle_4_q': 'Siklusku tidak teratur. Apakah aku tetap bisa memakai Lunary?',
      'faq_cycle_4_a': 'Bisa. Terus catat setiap haid agar aplikasi mempelajari polamu. Untuk siklus tidak teratur, anggap prediksi sebagai perkiraan, bukan tanggal pasti.',
      'faq_cycle_5_q': 'Bisakah Lunary dipakai sebagai alat kontrasepsi?',
      'faq_cycle_5_a': 'Tidak. Lunary adalah alat pelacak dan prediksinya hanya perkiraan, jadi tidak boleh dipakai sebagai metode kontrasepsi.',

      'faq_cat_acct': 'Profil & Akun',
      'faq_acct_1_q': 'Bagaimana cara mengganti nama atau email?',
      'faq_acct_1_a': 'Buka Edit Profil, ubah nama atau emailmu, lalu ketuk Simpan Perubahan.',
      'faq_acct_2_q': 'Bagaimana cara menambah, mengganti, atau menghapus foto profil?',
      'faq_acct_2_a': 'Ketuk foto profilmu. Jika belum punya foto, pilih Ambil foto atau Pilih dari galeri. Jika sudah ada, kamu bisa Edit, Ganti, atau Hapus.',
      'faq_acct_3_q': 'Bagaimana cara beralih antara satuan metrik dan imperial?',
      'faq_acct_3_a': 'Buka Edit Profil dan gunakan tombol "Sistem metrik" di atas kolom tinggi dan berat. Nilai yang sudah ada akan dikonversi otomatis.',
      'faq_acct_4_q': 'Bagaimana cara keluar?',
      'faq_acct_4_a': 'Buka tab Profil lalu ketuk "Keluar" di bawah daftar pengaturan.',
      'faq_acct_5_q': 'Bagaimana cara menghapus akunku?',
      'faq_acct_5_a': 'Buka Pengaturan Privasi > Hapus akunku. Ini juga menghapus data siklus yang sudah kamu catat.',

      'faq_cat_priv': 'Privasi & Keamanan',
      'faq_priv_1_q': 'Apakah datakku dibagikan atau dijual?',
      'faq_priv_1_a': 'Tidak. Datamu tidak pernah dijual. Baca selengkapnya di Pengaturan Privasi > Tentang privasi Lunary.',
      'faq_priv_2_q': 'Bagaimana cara mengubah persetujuan data?',
      'faq_priv_2_a': 'Buka Pengaturan Privasi > Kelola persetujuanmu, lalu aktifkan atau nonaktifkan izin opsional kapan saja.',
      'faq_priv_3_q': 'Apa itu notifikasi keamanan?',
      'faq_priv_3_a': 'Itu adalah peringatan tentang aktivitas yang berpotensi mencurigakan di akunmu. Selalu aktif dan dikirim ke email yang terhubung dengan akun Lunary-mu.',
      'faq_priv_4_q': 'Bisakah aku menghapus semua datakku?',
      'faq_priv_4_a': 'Bisa. Menghapus akun akan menghapus permanen profil serta semua data siklus dan kesehatan yang tercatat.',

      'faq_cat_fix': 'Pemecahan Masalah',
      'faq_fix_1_q': 'Foto profilku tidak berubah.',
      'faq_fix_1_a': 'Pastikan Lunary diizinkan mengakses foto atau kamera di pengaturan ponselmu, lalu coba lagi.',
      'faq_fix_2_q': 'Perubahanku tidak tersimpan.',
      'faq_fix_2_a': 'Setelah mengedit profil, selalu ketuk "Simpan Perubahan" di bagian bawah halaman Edit Profil.',
      'faq_fix_3_q': 'Aku tidak bisa masuk.',
      'faq_fix_3_a': 'Periksa apakah email dan kata sandimu benar. Jika masalah berlanjut, coba daftar ulang dengan email yang sama seperti sebelumnya.',
      'faq_fix_4_q': 'Aplikasi lambat atau berperilaku aneh.',
      'faq_fix_4_a': 'Tutup dan buka kembali aplikasi. Jika masalah masih ada, perbarui Lunary ke versi terbaru.',

      // ===== Cycle Insights=====
      'cycle_insights': 'Wawasan Siklus',
      'days_before_next_period':
      'Ada {n} hari lagi sebelum haid berikutnya dimulai.',
      'log_first_period':
      'Catat haid pertamamu agar Lunary bisa mulai memprediksi siklusmu.',
      'ring_follicular': 'Folikuler',
      'ring_fertile_window': 'Masa subur',
      'ring_luteal': 'Luteal',
      'symptom_prediction': 'Prediksi gejala',
      'symptom_prediction_body':
      'Merasa kurang bertenaga hari ini itu normal, hormonmu masih mencari ritmenya.',
      'symptom_dry_hair': 'Rambut kering',
      'symptom_tired': 'Lelah',
      'fertility_level': 'Tingkat kesuburan',
      'fertility': 'Kesuburan',
      'ovulation_in_days': 'Perkiraan ovulasi dalam {n} hari.',
      'ovulation_no_data': 'Belum cukup data untuk memprediksi ovulasi.',
      'hormonal_changes': 'Perubahan hormon',
      'hormonal_body': 'Kadar estrogen dan progesteron meningkat secara bertahap.',
      'estrogen': 'Estrogen',
      'progesterone': 'Progesteron',
      'lifestyle_guide': 'Panduan gaya hidup - {phase}',
      'sex_tips': 'Tips berhubungan intim',
      'sex_tips_body':
      'Gunakan pelumas berbahan dasar air jika terasa kering - lebih aman untuk kondom dibanding yang berbahan dasar minyak.',
      'diet_tips': 'Tips makanan',
      'diet_tips_body':
      'Kurangi asupan lemak jenuh untuk membantu menjaga berat badan sehat dan keseimbangan hormon.',
      'exercise_tips': 'Tips olahraga',
      'exercise_tips_body':
      'Jalan santai, kardio ringan, atau yoga cocok untuk fase ini agar energimu tetap seimbang.',

      // ===== Singkatan hari =====
      'wd_0': 'MIN', 'wd_1': 'SEN', 'wd_2': 'SEL', 'wd_3': 'RAB',
      'wd_4': 'KAM', 'wd_5': 'JUM', 'wd_6': 'SAB',

      'legend_predict_period': 'Prediksi Haid',

      // ===== Insights: section & kategori =====
      "ins_s1": "Mengenal Siklusmu",
      "ins_s2": "Tanya Jawab Seputar Haid",
      "ins_s3": "Meredakan Ketidaknyamanan",
      "ins_c1": "Memahami Siklus Haid",
      "ins_c2": "Hormon & Keseimbangan",
      "ins_c3": "Variasi Lama Haid",
      "ins_c4": "Suhu Basal Tubuh (BBT)",
      "ins_c5": "Haid Tidak Teratur",
      "ins_c6": "Haid Terlambat",
      "ins_c7": "Bercak vs Darah Haid Normal",
      "ins_c8": "Haid Sangat Deras (Menoragia)",
      "ins_c9": "Meredakan Kram Haid",
      "ins_c10": "Mengatasi Mood Swing",
      "ins_c11": "Tips Nutrisi & Pola Makan",
      "ins_c12": "Olahraga & Peregangan",

      // ===== Artikel 1 =====
      "ins_a1_title": "Memahami Haidmu — Apa yang Terjadi Selama Siklus Haid?",
      "ins_a1_summary": "Siklus haidmu lebih dari sekadar hari-hari saat kamu mengalami perdarahan. Ini adalah proses berulang yang melibatkan hormon, ovarium, dan rahim untuk mempersiapkan tubuh menghadapi kemungkinan kehamilan.",
      "ins_a1_content": """Pendahuluan
          Siklus haidmu lebih dari sekadar hari-hari saat kamu mengalami perdarahan. Ini adalah proses berulang yang melibatkan hormon, ovarium, dan rahim untuk mempersiapkan tubuh menghadapi kemungkinan kehamilan.
          
          Memahami proses ini dapat membantumu mengenali perubahan pada tubuh, memperkirakan kapan haid berikutnya akan datang, dan mengenali gejala yang perlu diperhatikan.
          
          Meskipun banyak orang menggambarkan siklus haid berlangsung 28 hari, siklus tidak selalu mengikuti jadwal yang sama. Panjang siklus dan gejalanya bisa berbeda dari satu orang ke orang lain, bahkan kadang dari bulan ke bulan.
          
          Pelacak haid dapat membantumu mengamati perubahan ini tanpa mengharapkan tubuhmu selalu mengikuti kalender yang persis.
          
          1. Fase Menstruasi: Saat Haidmu Dimulai
          Hari pertama perdarahan haid dihitung sebagai Hari ke-1 siklusmu.
          
          Pada fase ini, rahim meluruhkan lapisan yang terbentuk selama siklus sebelumnya. Lapisan ini keluar dari tubuh melalui vagina sebagai darah dan jaringan haid.
          
          Perdarahan haid umumnya berlangsung sekitar dua sampai tujuh hari, meskipun pengalaman tiap orang berbeda.
          
          Kamu mungkin mengalami gejala seperti:
          - Kram perut atau nyeri punggung bawah.
          - Kelelahan atau energi lebih rendah.
          - Sakit kepala.
          - Perut kembung.
          - Perubahan nafsu makan.
          - Emosi lebih sensitif.
          
          Gejala ini tidak sama untuk semua orang. Ada yang merasa cukup nyaman saat haid, sementara yang lain mengalami gejala yang mengganggu aktivitas sehari-hari.
          
          Apa yang bisa membantu?
          Utamakan kenyamanan, makan teratur, tetap terhidrasi, dan gunakan kompres hangat jika kamu mengalami kram. Catat intensitas perdarahan dan gejalamu di pelacak untuk memahami polamu sendiri.
          
          2. Fase Folikuler: Bersiap Menuju Ovulasi
          Fase folikuler dimulai pada hari pertama haid dan berlanjut hingga ovulasi.
          
          Pada fase ini, otak melepaskan hormon yang merangsang ovarium untuk mengembangkan folikel. Setiap folikel berisi sel telur yang belum matang, dan biasanya satu folikel menjadi dominan. Sementara itu, kadar estrogen naik dan membantu lapisan rahim terbentuk kembali.
          
          Saat haidmu berakhir, kamu mungkin merasa energi atau moodmu mulai membaik. Namun, perubahan ini tidak dijamin, dan tidak boleh dianggap sebagai aturan tentang bagaimana seharusnya kamu merasa.
          
          Beberapa orang melihat perubahan pada lendir serviks saat ovulasi mendekat. Lendir bisa menjadi lebih bening, lebih basah, dan lebih licin.
          
          Apa yang bisa membantu?
          Gunakan waktu ini untuk mengamati energi, tidur, dan moodmu. Jika kamu merasa lebih berenergi, kamu bisa menjadwalkan aktivitas yang butuh konsentrasi atau tenaga. Jika tidak ada perbedaan, itu juga normal.
          
          3. Fase Ovulasi: Saat Sel Telur Dilepaskan
          Ovulasi terjadi ketika ovarium melepaskan sel telur. Pada siklus yang umum, ini terjadi sebelum haid berikutnya, tetapi waktunya tepatnya bervariasi.
          
          Ovulasi sering diperkirakan terjadi sekitar 14 hari sebelum haid berikutnya, bukan selalu di Hari ke-14. Prediksi berbasis kalender tidak dapat memastikan hari ovulasi yang sebenarnya.
          
          Beberapa orang merasakan nyeri panggul ringan, perubahan lendir serviks, atau peningkatan gairah seksual di sekitar waktu ini. Orang lain tidak merasakan gejala yang jelas.
          
          Kehamilan bisa terjadi ketika ada sperma di sekitar masa subur, yaitu hari-hari menjelang ovulasi dan sesaat setelahnya.
          
          Apa yang bisa membantu?
          Jika kamu melacak siklus untuk kesadaran kesehatan umum, catat setiap perubahan yang kamu amati. Jika kamu ingin menghindari kehamilan, jangan mengandalkan aplikasi pelacak haid saja sebagai metode kontrasepsi.
          
          4. Fase Luteal: Bersiap Menuju Haid Berikutnya
          Setelah ovulasi, tubuh menghasilkan lebih banyak progesteron untuk menopang lapisan rahim. Jika tidak terjadi kehamilan, kadar hormon akhirnya turun, dan haid berikutnya dimulai.
          
          Selama fase luteal, sebagian orang mengalami sindrom pramenstruasi (PMS).
          
          Gejala yang mungkin muncul:
          - Mood swing atau mudah marah.
          - Payudara terasa nyeri.
          - Perut kembung.
          - Keinginan makan makanan tertentu.
          - Sakit kepala.
          - Perubahan pola tidur.
          - Kelelahan atau sulit berkonsentrasi.
          
          Gejala PMS bisa dimulai beberapa hari atau minggu sebelum haid dan biasanya membaik setelah haid dimulai. Intensitasnya bisa berbeda antarindividu dan antarsiklus.
          
          Apa yang bisa membantu?
          Jaga pola tidur teratur, makan seimbang, tetap aktif bergerak jika nyaman, dan sediakan waktu untuk bersantai. Mencatat gejala selama beberapa siklus dapat membantumu memahami apakah gejala itu mengikuti pola yang berulang.
          
          Mengapa Melacak Siklus Itu Penting?
          Mencatat haid berguna lebih dari sekadar memprediksi tanggal perdarahan berikutnya. Ini dapat membantumu mengenali perubahan pada kesehatan haidmu.
          
          Pertimbangkan untuk mencatat hal-hal berikut:
          - Tanggal mulai dan berakhirnya haid: Membantu memperkirakan panjang siklus dan lama perdarahan
          - Intensitas perdarahan: Membantu mengenali haid yang tidak biasanya deras atau ringan
          - Tingkat nyeri: Menunjukkan pola kram dan ketidaknyamanan
          - Mood: Membantu mengenali perubahan emosi yang berulang
          - Tidur dan energi: Membantu mengamati perubahan kelelahan dan istirahat
          - Gejala lain: Membuat catatan yang berguna untuk kunjungan ke tenaga kesehatan
          
          Aplikasi pelacak memperkirakan tanggal di masa depan berdasarkan informasi yang kamu masukkan. Aplikasi tidak dapat mendiagnosis suatu kondisi, memastikan ovulasi, atau menjamin kapan haid berikutnya akan datang.
          
          Seperti Apa Siklus Haid yang Normal?
          Tidak ada satu panjang siklus yang berlaku untuk semua orang. Bagi banyak orang dewasa, siklus sekitar 21–35 hari bisa dianggap normal, sedangkan pola siklus bisa lebih bervariasi saat remaja dan menjelang menopause.
          
          Haid yang sesekali berubah tidak otomatis menandakan masalah kesehatan. Namun, ketidakteraturan yang berulang, perdarahan yang sangat deras, nyeri hebat, atau perubahan mendadak dari pola biasamu perlu diperhatikan.
          
          Penutup
          Memahami siklus haid membantumu mengenali apa yang terjadi di dalam tubuhmu, alih-alih menganggap setiap gejala sebagai kejutan.
          
          Dengan mencatat tanggal, gejala, dan pengalaman pribadimu, kamu bisa mendapatkan gambaran siklus yang lebih jelas. Tujuannya bukan membuat tubuhmu mengikuti jadwal yang sempurna, melainkan membantumu mengenali pola normalmu dan menyadari perubahan yang berarti.""",

                // ===== Artikel 2 & 3 =====
                "ins_a2_title": "Kenali 4 Hormon Utama yang Mengatur Siklus Perempuan",
                "ins_a2_summary": "Estrogen, Progesteron, FSH, dan LH: cara kerjanya, peran di dalam tubuh, dan dampak ketidakseimbangannya.",
                "ins_a2_content": """Sistem reproduksi perempuan diatur dengan cermat oleh empat hormon utama:
          
          1. Estrogen:
          Hormon ini membangun dan menebalkan lapisan rahim, meningkatkan elastisitas kulit, mendukung kesehatan tulang, dan memicu produksi lendir serviks yang subur.
          
          2. Progesteron:
          Dipertahankan setelah ovulasi untuk menenangkan rahim dan mendukung kehamilan. Progesteron memberi efek menenangkan pada sistem saraf, tetapi kadar yang tinggi tanpa estrogen yang cukup untuk menyeimbangkannya bisa menyebabkan perut kembung, sembelit, dan payudara nyeri.
          
          3. FSH (Follicle Stimulating Hormone):
          Diproduksi oleh kelenjar pituitari di otak untuk mengatur pematangan folikel sel telur di ovarium.
          
          4. LH (Luteinizing Hormone):
          Pemicu utama ovulasi. Tanpa lonjakan LH yang cukup, sel telur tidak akan dilepaskan dari folikel.""",

                "ins_a3_title": "Tanda-Tanda Ketidakseimbangan Hormon pada Perempuan",
                "ins_a3_summary": "Tanda fisik dan mental saat estrogen dan progesteron tidak seimbang.",
                "ins_a3_content": """Ketidakseimbangan hormon sering disebabkan oleh stres kronis, pola makan yang buruk, atau kondisi medis tertentu. Tandanya meliputi:
          
          - Haid tidak teratur atau sering terlewat beberapa bulan.
          - Jerawat membandel di sekitar garis rahang dan dagu.
          - Kenaikan berat badan yang sulit dikendalikan.
          - Kelelahan berlebihan meskipun tidurmu cukup.
          - Mood swing ekstrem dan kecemasan tinggi sebelum haid.""",

                // ===== Artikel 4 =====
                "ins_a4_title": "Mengapa Lama Haid Bisa Berbeda, dari 3 hingga 7 Hari?",
                "ins_a4_summary": "Pelajari mengapa lama perdarahan haid berbeda pada tiap orang, apa yang dianggap normal secara klinis, dan apa kata penelitian medis.",
                "ins_a4_content": """Pendahuluan
          Pernahkah kamu bertanya-tanya mengapa haidmu berlangsung 3 hari sementara orang lain mengalami perdarahan selama 7 hari?
          
          Variasi lama haid adalah fenomena fisiologis yang sepenuhnya normal. Menurut standar kesehatan reproduksi global, lama haid yang normal berkisar antara 2 sampai 8 hari (rata-rata 3 sampai 7 hari). Siklus 3 hari maupun 7 hari sama-sama berada dalam rentang yang sehat secara medis.
          
          Mengapa Lamanya Bisa Berbeda?
          1. Dinamika Hormon (Estrogen & Progesteron)
          Estrogen menentukan seberapa tebal lapisan endometrium terbentuk selama fase folikuler, sedangkan progesteron menstabilkannya. Perbedaan kadar hormon berpengaruh langsung pada seberapa banyak jaringan yang luruh saat haid.
          
          2. Aktivitas Enzim Fibrinolitik
          Rahim menghasilkan enzim fibrinolitik alami yang mengatur pembekuan darah dan seberapa cepat lapisan rahim luruh dan keluar dari tubuh.
          
          3. Usia & Tahap Reproduksi
          Lama siklus secara alami berubah-ubah saat remaja (tidak lama setelah haid pertama) dan saat perimenopause karena pola ovulasi yang berubah.
          
          4. Gaya Hidup & Faktor Biologis
          Tingkat stres, Indeks Massa Tubuh (IMT), nutrisi, dan aktivitas fisik berperan besar dalam variasi kecil pada siklus.
          
          Istilah Klinis yang Perlu Diketahui:
          - Durasi Normal: Perdarahan berlangsung antara 2 sampai 8 hari.
          - Oligomenore: Perdarahan yang tidak biasanya singkat atau jarang (kurang dari 2 hari).
          - Menoragia: Perdarahan berlebihan atau berkepanjangan lebih dari 8 hari.
          
          Kapan Harus Berkonsultasi ke Dokter?
          Meski 3 sampai 7 hari itu normal, perubahan drastis yang mendadak dari pola biasamu, perdarahan lebih dari 8 hari, atau nyeri hebat sebaiknya diperiksa oleh tenaga kesehatan.
          
          Penutup
          Setiap tubuh punya ritme uniknya sendiri. Melacak siklus membantumu memahami lama haid dasarmu sendiri, bukan membandingkan diri dengan orang lain.""",

                // ===== Artikel 5 =====
                "ins_a5_title": "Mendeteksi Ovulasi dengan Suhu Basal Tubuh",
                "ins_a5_summary": "Teknik mencatat suhu tubuh terendahmu di pagi hari untuk memastikan ovulasi.",
                "ins_a5_content": """Suhu Basal Tubuh (BBT) adalah suhu istirahat terendah tubuhmu, diukur tepat setelah bangun tidur di pagi hari, sebelum aktivitas fisik apa pun, termasuk bangun dari tempat tidur.
          
          Cara Melakukannya:
          Gunakan termometer basal (yang akurat sampai dua angka desimal). Ukur suhu di bawah lidah setiap pagi pada waktu yang sama.
          
          Grafik Suhu:
          Sebelum ovulasi, BBT berada di rentang yang lebih rendah (sekitar 36,1°C – 36,4°C). Setelah ovulasi, progesteron yang dilepaskan menaikkan suhu tubuhmu sebesar 0,2°C – 0,5°C sampai siklus berakhir.""",

                // ===== Artikel 6 =====
                "ins_a6_title": "Penyebab Utama Haid Tidak Teratur",
                "ins_a6_summary": "Faktor-faktor yang memicu siklus yang lambat, terlalu sering, atau sering terlewat.",
                "ins_a6_content": """Siklus haid dianggap tidak teratur jika lebih pendek dari 21 hari atau lebih panjang dari 35 hari beberapa kali berturut-turut.
          
          Penyebab Utama:
          1. Stres Kronis: Stres meningkatkan kadar kortisol, yang bisa menghambat sinyal dari otak ke ovarium.
          2. Pola Makan & Diet Ketat: Tubuh yang kekurangan energi akan menunda ovulasi untuk menghemat kalori.
          3. Sindrom Ovarium Polikistik (PCOS): Ketidakseimbangan androgen yang menghambat pematangan folikel.
          4. Gangguan Tiroid: Kelenjar tiroid yang terlalu aktif (hipertiroid) atau kurang aktif (hipotiroid) memengaruhi hormon reproduksi.""",

                // ===== Artikel 7 =====
                "ins_a7_title": "Haid Terlambat — Penyebab Umum dan yang Bisa Kamu Lakukan",
                "ins_a7_summary": "Haid yang terlambat tidak otomatis berarti ada masalah. Pahami kemungkinan penyebabnya, termasuk stres, perubahan berat badan, olahraga, dan kehamilan.",
                "ins_a7_content": """Pendahuluan
          Menunggu haid datang kadang membuat stres, terutama ketika tanggal yang diperkirakan lewat tanpa tanda-tanda haid.
          
          Haid yang terlambat tidak otomatis berarti ada masalah. Siklus haid bisa bervariasi secara alami, dan beberapa faktor dapat memengaruhi kapan perdarahan dimulai.
          
          Stres, perubahan berat badan, olahraga intens, kehamilan, kondisi hormonal, dan obat-obatan tertentu semuanya bisa memengaruhi waktu haid.
          
          Memahami kemungkinan penyebabnya dapat membantumu memutuskan langkah berikutnya, alih-alih mengandalkan asumsi atau mengkhawatirkan setiap perubahan pada siklusmu.
          
          Apa Artinya Haid Terlambat?
          Haid dianggap terlambat jika belum dimulai di sekitar waktu yang kamu perkirakan.
          Namun, aplikasi pelacak haid memperkirakan haid berikutnya berdasarkan tanggal-tanggal sebelumnya. Aplikasi tidak dapat memprediksi tanggal mulai yang pasti.
          Siklusmu sesekali bisa lebih pendek atau lebih panjang dari biasanya. Ini bisa terjadi meskipun kamu secara umum sehat.
          
          1. Kehamilan
          Jika kamu pernah berhubungan seksual yang bisa menyebabkan kehamilan, kehamilan adalah salah satu penyebab penting haid yang tidak datang. Tes kehamilan di rumah mendeteksi hormon hCG dalam urine. Sebagian besar tes bisa dipakai mulai hari pertama haid terlambat. Jika kamu tidak tahu kapan haidmu seharusnya datang, ikuti petunjuk pada tes; melakukan tes minimal 21 hari setelah hubungan seksual tanpa perlindungan terakhir adalah pedoman umum yang berguna.
          
          2. Stres dan Tekanan Emosional
          Stres dapat memengaruhi sistem hormonal yang terlibat dalam ovulasi dan haid. Waktu haid bisa berubah selama masa yang sangat menegangkan, seperti ujian, perubahan besar dalam hidup, masalah keluarga, atau tekanan emosional yang berkepanjangan.
          
          3. Perubahan Mendadak pada Berat Badan atau Kebiasaan Makan
          Penurunan atau kenaikan berat badan yang signifikan, atau asupan energi yang kurang, dapat memengaruhi hormon yang mengatur ovulasi. Pola makan yang membatasi, sering melewatkan makan, atau berolahraga intens tanpa nutrisi yang cukup dapat mengganggu siklus haid.
          
          4. Olahraga Intens dan Tekanan Fisik
          Aktivitas fisik mendukung kesehatan secara umum, tetapi olahraga yang sangat intens disertai nutrisi yang kurang atau pemulihan yang tidak memadai dapat mengganggu fungsi hormon reproduksi yang normal.
          
          5. Kondisi Hormonal
          Beberapa kondisi medis dapat memengaruhi waktu haid. Misalnya, sindrom ovarium polikistik (PCOS) bisa dikaitkan dengan haid yang tidak teratur atau jarang. Gangguan tiroid dan kondisi hormonal lainnya juga dapat mengganggu siklus haid.
          
          6. Obat-obatan dan Kontrasepsi
          Beberapa kontrasepsi hormonal dapat mengubah pola perdarahan. Tergantung metodenya, haid bisa menjadi lebih ringan, lebih jarang, tidak teratur, atau tidak datang sama sekali.
          
          7. Masa Remaja dan Perimenopause
          Siklus haid mungkin kurang bisa diprediksi pada beberapa tahun pertama setelah haid dimulai. Perubahan hormon saat perimenopause juga bisa membuat haid tidak teratur.
          
          Apa yang Harus Dilakukan Saat Haid Terlambat?
          Langkah 1: Periksa riwayat siklusmu
          Langkah 2: Pertimbangkan tes kehamilan
          Langkah 3: Tinjau perubahan yang baru terjadi
          Langkah 4: Cari saran medis bila perlu
          
          Kapan Harus Menemui Tenaga Kesehatan?
          Pertimbangkan untuk mencari saran medis jika:
          - Kamu melewatkan tiga kali haid berturut-turut.
          - Siklusmu menjadi tidak teratur secara terus-menerus.
          - Haidmu terlambat dan kamu mengalami perubahan berat badan yang tidak jelas penyebabnya atau kelelahan yang tidak biasa.
          - Kamu memiliki gejala lain yang membuatmu khawatir.
          
          Bisakah Haid Dipercepat?
          Tidak ada obat rumahan yang aman untuk semua orang dan terbukti membuat haid yang terlambat segera datang. Berhati-hatilah terhadap saran di internet yang melibatkan vitamin dosis tinggi, ramuan herbal, atau obat hormonal tanpa resep.
          
          Penutup
          Haid yang terlambat bisa memiliki banyak penjelasan, dan satu siklus yang terlambat tidak otomatis menandakan masalah serius.""",

                // ===== Artikel 8 =====
                "ins_a8_title": "Membedakan Bercak Cokelat dari Darah Haid",
                "ins_a8_summary": "Pelajari perbedaan jumlah, warna, dan penyebab bercak di luar masa haid.",
                "ins_a8_content": """Bercak (spotting) adalah perdarahan ringan, biasanya berupa tetesan merah tua atau cokelat pada celana dalam yang tidak memerlukan pembalut tebal.
          
          Penyebab Bercak di Luar Masa Haid:
          - Perdarahan Implantasi: Terjadi 1–2 minggu setelah pembuahan saat embrio menempel di rahim.
          - Perdarahan Ovulasi: Lonjakan hormon ringan saat sel telur dilepaskan.
          - Efek Kontrasepsi: Awal penggunaan pil KB atau IUD.""",

                // ===== Artikel 9 =====
                "ins_a9_title": "Haid Sangat Deras (Menoragia) — Tanda, Penyebab, dan Penanganan",
                "ins_a9_summary": "Perdarahan yang tidak biasanya deras, berlangsung lebih lama dari seharusnya, atau mengganggu aktivitas sehari-hari bisa menandakan kondisi yang perlu perhatian medis.",
                "ins_a9_content": """Pendahuluan
          Perdarahan haid berbeda pada tiap orang. Sebagian orang haidnya relatif ringan, sementara yang lain mengalami perdarahan yang lebih deras.
          
          Namun, perdarahan yang tidak biasanya deras, berlangsung lebih lama dari seharusnya, atau mengganggu aktivitas sehari-hari bisa menandakan kondisi yang perlu perhatian medis.
          
          Istilah menoragia secara tradisional dipakai untuk menggambarkan perdarahan haid yang deras. Sekarang, tenaga kesehatan sering memakai istilah yang lebih luas, yaitu perdarahan haid berat, untuk menggambarkan perdarahan yang secara signifikan memengaruhi kualitas hidup seseorang secara fisik, emosional, sosial, atau praktis.
          
          Haid yang deras bukan sesuatu yang otomatis harus kamu terima sebagai hal normal, terutama jika membuatmu kelelahan atau mengganggu aktivitas sehari-hari. Pilihan penanganan tersedia, dan pendekatan yang tepat bergantung pada penyebabnya.
          
          Bagaimana Mengenali Perdarahan Haid yang Berat?
          Kamu mungkin mengalami perdarahan haid berat jika menemukan satu atau lebih hal berikut:
          - Kamu perlu mengganti pembalut atau tampon setiap satu sampai dua jam.
          - Kamu rutin perlu memakai lebih dari satu produk haid sekaligus.
          - Kamu mengeluarkan gumpalan darah yang besar.
          - Haidmu berlangsung lebih dari tujuh hari.
          - Darah sering tembus ke pakaian atau seprai.
          - Kamu menghindari aktivitas karena khawatir akan perdarahan.
          - Kamu merasa sangat lelah, lemas, atau sesak napas.
          
          Apa Penyebab Perdarahan Haid yang Berat?
          1. Perubahan Hormon: Perubahan pada ovulasi atau keseimbangan hormon dapat memengaruhi pola dan jumlah perdarahan haid.
          2. Fibroid dan Polip Rahim: Pertumbuhan di dalam atau di sekitar rahim/lapisan rahim.
          3. Gangguan Perdarahan: Kondisi yang memengaruhi pembekuan darah.
          4. Obat-obatan dan Kontrasepsi Tertentu: Beberapa obat dapat memengaruhi perdarahan haid.
          5. Kondisi Medis Lain: Kondisi yang melibatkan rahim, ovarium, atau sistem hormonal.
          
          Mengapa Perdarahan Berat Perlu Diwaspadai?
          Kehilangan darah berulang dapat menyebabkan kekurangan zat besi dan anemia defisiensi besi.
          Gejala yang mungkin muncul meliputi kelelahan terus-menerus, lemas, pusing, sakit kepala, kulit pucat, sesak napas, dan sulit berkonsentrasi.
          
          Apa yang Harus Dilakukan Jika Haidmu Deras?
          1. Catat Perdarahanmu
          2. Perhatikan Tingkat Energimu
          3. Konsumsi Makanan Kaya Zat Besi
          4. Buat Janji Pemeriksaan Medis
          
          Kapan Perdarahan Berat Menjadi Keadaan Darurat?
          Segera cari pertolongan medis jika kamu mengalami perdarahan deras dan merasa mau pingsan, sangat pusing atau lemas, nyeri dada atau sesak napas, atau pembalut/tampon penuh setiap jam selama dua jam berturut-turut.
          
          Penutup
          Perdarahan haid berat dapat memengaruhi kesehatan fisik sekaligus kualitas hidupmu, tetapi kondisi ini bisa ditangani.""",

                // ===== Artikel 10 & 11 =====
                "ins_a10_title": "Meredakan Ketidaknyamanan Saat Haid — Panduan agar Lebih Nyaman",
                "ins_a10_summary": "Beberapa cara perawatan diri yang sederhana dapat membantu mengurangi ketidaknyamanan dan membuat haidmu lebih mudah dijalani.",
                "ins_a10_content": """Pendahuluan
          Menstruasi adalah bagian alami dari siklus haid, tetapi bukan berarti selalu terasa nyaman. Bagi sebagian orang, haid disertai kram perut, nyeri punggung, perut kembung, sakit kepala, payudara nyeri, kelelahan, atau perubahan mood.
          
          1. Gunakan Kompres Hangat untuk Merilekskan Otot
          Menempelkan kehangatan di perut bagian bawah atau punggung bawah adalah salah satu cara paling sederhana untuk meredakan kram haid. Bantalan pemanas, kompres hangat, atau botol air panas dapat membantu merilekskan otot dan membuat kram terasa lebih bisa ditoleransi.
          
          2. Tetap Terhidrasi Sepanjang Hari
          Minum cukup air mendukung fungsi normal tubuhmu dan dapat membantumu merasa lebih baik saat haid.
          
          3. Utamakan Istirahat dan Tidur yang Berkualitas
          Kelelahan umum terjadi di sekitar masa haid. Usahakan menjaga jadwal tidur yang konsisten dan beri dirimu waktu istirahat yang cukup.
          
          4. Makan Teratur dan Seimbang
          Usahakan menyertakan kombinasi karbohidrat, protein, lemak sehat, buah, dan sayuran dalam makananmu.
          
          5. Pilih Gerakan yang Lembut
          Berjalan, yoga lembut, peregangan, dan bersepeda santai dapat membantu sebagian orang merasa lebih nyaman.
          
          6. Siapkan Kit Kenyamanan Haid Pribadimu
          - Produk haid yang kamu sukai.
          - Celana dalam cadangan.
          - Obat pereda nyeri.
          - Bantalan hangat yang bisa dipakai ulang atau plester hangat.
          - Air minum dan camilan.
          
          7. Catat Gejalamu
          Catat kapan haidmu mulai dan berakhir, seberapa kuat kramnya, dan tingkat energimu.
          
          Kapan Harus Mencari Saran Medis?
          Cari saran medis jika nyerimu hebat, makin parah, atau mengganggu aktivitas sehari-hari.""",

                "ins_a11_title": "Kram Haid Dijelaskan — Penyebab, Cara Meredakan, dan Kapan Harus Mencari Bantuan",
                "ins_a11_summary": "Pelajari apa yang menyebabkan kram haid dan pendekatan apa yang dapat membantu membuat gejalanya lebih mudah ditangani.",
                "ins_a11_content": """Pendahuluan
          Kram haid bisa terasa seperti nyeri tumpul, tekanan, atau rasa mengencang di perut bagian bawah.
          
          Mengapa Kram Haid Terjadi?
          Selama haid, rahim berkontraksi untuk membantu meluruhkan lapisannya. Tubuh menghasilkan zat alami bernama prostaglandin yang berperan dalam kontraksi ini. Aktivitas prostaglandin yang lebih tinggi dikaitkan dengan kontraksi rahim yang lebih kuat (dismenore primer). Dismenore sekunder dikaitkan dengan kondisi yang mendasari seperti endometriosis atau fibroid.
          
          Pilihan Praktis untuk Meredakan:
          1. Kompres Hangat di Perut Bagian Bawah
          2. Coba Olahraga Ringan dan Peregangan
          3. Istirahat dan Perbaiki Rutinitas Tidurmu
          4. Pertimbangkan Obat Pereda Nyeri secara Aman (OAINS)
          5. Catat Nyerimu
          
          Kapan Kram Haid Menjadi Tanda Peringatan?
          Cari saran medis jika kram rutin membuatmu tidak bisa sekolah atau bekerja, jika nyeri hebat atau makin parah, atau jika nyeri muncul di luar masa haid.""",

                // ===== Artikel 12 =====
                "ins_a12_title": "Mengatasi Mood Swing Sebelum dan Saat Haid",
                "ins_a12_summary": "Pahami gejala emosional PMS dan temukan strategi seperti menjaga tidur, mengelola stres, dan berkomunikasi dengan jelas untuk melewati perubahan mood.",
                "ins_a12_content": """Pendahuluan
          Pernahkah kamu merasa sangat emosional, mudah marah, cemas, atau lelah pada hari-hari sebelum haid? Pengalaman ini sering dikaitkan dengan sindrom pramenstruasi (PMS).
          
          Mengapa Moodmu Bisa Berubah di Sekitar Masa Haid?
          Fluktuasi hormon sepanjang siklus haid dapat memengaruhi sistem yang terlibat dalam pengaturan mood. Kualitas tidur, stres, ketidaknyamanan fisik, dan keadaan pribadi juga memengaruhi perasaanmu.
          
          Strategi Praktis:
          1. Kenali Pola Emosimu
          2. Jaga Tidurmu
          3. Gerakkan Tubuhmu dengan Cara yang Kamu Sukai
          4. Makan Teratur dan Seimbang
          5. Latih Teknik Mengelola Stres
          6. Sampaikan Kebutuhanmu
          
          Kapan Harus Mencari Dukungan Profesional?
          Jika gejala mood terus-menerus mengganggu hubungan, prestasi akademik, pekerjaan, atau fungsi sehari-hari, pertimbangkan untuk berbicara dengan tenaga kesehatan (misalnya untuk dievaluasi kemungkinan PMDD).""",

                // ===== Artikel 13 =====
                "ins_a13_title": "Tips Nutrisi dan Pola Makan untuk Siklus Haid yang Lebih Sehat",
                "ins_a13_summary": "Fokus membangun kebiasaan makan yang konsisten dan kaya zat besi, karbohidrat kompleks, protein, kalsium, serta cukup cairan untuk mendukung energi dan pencernaanmu.",
                "ins_a13_content": """Pendahuluan
          Makanan berperan penting dalam mendukung kesehatanmu secara keseluruhan sepanjang siklus haid. Pola makan seimbang dapat membantu memenuhi nutrisi yang dibutuhkan tubuhmu.
          
          1. Sertakan Makanan Kaya Zat Besi: Daging sapi, ikan, telur, kacang-kacangan, lentil, tahu, tempe, bayam. Padukan zat besi nabati dengan vitamin C.
          2. Pilih Karbohidrat Kompleks: Nasi merah, oat, roti gandum utuh, kentang.
          3. Cukupi Protein: Telur, ayam, ikan, tahu, tempe, kacang-kacangan, yogurt.
          4. Sertakan Makanan Kaya Kalsium: Susu, yogurt, keju, sayuran hijau.
          5. Konsumsi Buah dan Sayur Secara Teratur: Pisang, jeruk, jambu biji, bayam, wortel.
          6. Tetap Terhidrasi dan Perhatikan Perut Kembung: Minum air secara teratur.
          7. Pahami Kafein, Gula, dan Keinginan Makan Tertentu: Usahakan seimbang, bukan menghindari secara ketat.
          8. Berhati-hatilah dengan Suplemen dan Tren Diet Haid: Diskusikan suplemen dengan tenaga profesional yang berkualifikasi.
          
          Contoh Pola Makan Seimbang dalam Sehari:
          - Sarapan: Oatmeal dengan pisang, yogurt, dan kacang-kacangan.
          - Makan siang: Nasi, ikan bakar atau tempe, dan sayuran hijau.
          - Camilan: Jambu biji atau jeruk dengan segenggam kacang.
          - Makan malam: Ayam, tahu, atau kacang-kacangan dengan sayuran serta nasi atau kentang.""",

                // ===== Artikel 14 =====
                "ins_a14_title": "Olahraga dan Peregangan agar Lebih Nyaman Saat Haid",
                "ins_a14_summary": "Temukan gerakan berdampak rendah seperti berjalan, Child's Pose, Cat-Cow, dan pelvic tilt untuk meredakan otot kaku dan ketegangan panggul.",
                "ins_a14_content": """Pendahuluan
          Aktivitas fisik yang lembut dapat membantu sebagian orang mengatasi ketidaknyamanan haid dan memperbaiki mood.
          
          1. Berjalan: Cara Sederhana untuk Tetap Aktif (Mulai dengan 5-10 menit dengan langkah santai).
          2. Child's Pose: Berlutut, turunkan tubuh bagian atas ke depan di atas matras, rentangkan lengan, dan bernapaslah perlahan.
          3. Cat-Cow Stretch: Dalam posisi merangkak, lengkungkan punggung perlahan saat menarik napas dan bulatkan punggung saat mengembuskan napas.
          4. Knees-to-Chest Stretch: Berbaring telentang dan tarik lutut perlahan ke arah dada selama 15-30 detik.
          5. Gentle Seated Forward Fold: Duduk dengan kaki terjulur dan condongkan badan ke depan dari pinggul.
          6. Pelvic Tilts: Berbaring telentang dengan lutut ditekuk dan miringkan panggul perlahan untuk menekan punggung bawah ke lantai.
          7. Coba Kardio Berdampak Rendah: Berenang atau bersepeda statis dengan intensitas yang nyaman.
          
          Rutinitas Gerak Haid 10 Menit yang Lembut:
          1. Berjalan atau berjalan di tempat dengan lembut (2 menit pemanasan)
          2. Cat-Cow Stretch (2 menit)
          3. Child's Pose (2 menit)
          4. Knees-to-Chest Stretch (2 menit)
          5. Napas perlahan dan istirahat (2 menit)""",

        'palette_lavender_name': 'Lavender',
        'palette_lavender_subtitle': 'Ungu dan merah muda lembut',

        'palette_lunary_name': 'Lunary',
        'palette_lunary_subtitle': 'Merah Muda & Ungu',
        'palette_sunset_name': 'Senja',
        'palette_sunset_subtitle': 'Merah & Oranye',
        'palette_ocean_name': 'Samudra',
        'palette_ocean_subtitle': 'Biru & Hijau',

        'rep_cycle_length': 'Panjang siklus',
        'rep_cycle_length_sub':
        'Jumlah hari dari hari pertama haid sampai hari pertama haid berikutnya',
        'rep_cycle_empty':
        'Catat minimal dua kali haid di Kalender untuk melihat panjang siklusmu.',
        'rep_period_length': 'Lama haid',
        'rep_period_length_sub': 'Berapa hari setiap haid berlangsung',
        'rep_period_empty':
        'Selesaikan satu periode haid di Kalender untuk melihat berapa lama haidmu.',
        'rep_average': 'Rata-rata',
        'rep_shortest': 'Terpendek',
        'rep_longest': 'Terpanjang',
        'rep_n_days': '{n} hari',
        'rep_disclaimer':
        'Grafik ini berdasarkan haid yang kamu catat. Lunary adalah alat pelacak, bukan perangkat medis.',

        'charts_reports': 'Grafik & laporan',
        'rep_avg_cycles': 'Rata-rata {avg} hari · {n} siklus',
        'rep_log_two': 'Catat minimal 2 kali haid di Kalender',

        'trk_saved': 'Tersimpan.',
        'trk_deleted': 'Catatan dihapus.',
        'trk_add_water': 'Tambah air minum',
        'trk_add_entry': 'Tambah catatan',
        'trk_add_item': 'Tambah {item}',
        'trk_tip':
        'Tips: atur pengingat harian di Profil > Pengingat agar kamu tidak lupa mencatat.',
        'trk_empty':
        'Belum ada catatan. Ketuk tombol di bawah untuk mencatat yang pertama.',
        'trk_empty_range': 'Tidak ada catatan dalam {n} hari terakhir.',
        'trk_dashed': 'Garis putus-putus = perkiraan hari ovulasi',
        'trk_latest': 'Terbaru',
        'trk_highest': 'Tertinggi',
        'trk_history': 'Riwayat',
        'trk_nothing': 'Belum ada yang dicatat.',
        'trk_water_note': 'Jumlah akan ditambahkan ke total hari itu.',
        'trk_err_number': 'Masukkan angka.',
        'trk_err_range': 'Masukkan nilai antara {min} dan {max}.',
        'trk_amount': 'Jumlah',
        'trk_value': 'Nilai',
        'trk_save': 'Simpan',

        'ct_screen_title': 'Tipe siklus',
        'ct_log_action': 'Catat haidmu di Kalender',
        'ct_label_short': 'Pendek',
        'ct_label_long': 'Panjang',
        'ct_label_typical': 'Umum',
        'ct_label_regular': 'Teratur',
        'ct_label_irregular': 'Tidak teratur',
        'ct_label_not_enough': 'Data belum cukup',
        'ct_cl_none_desc':
        'Catat minimal dua kali haid di Kalender, atau isi panjang siklusmu di Siklus dan ovulasi.',
        'ct_cl_short_desc':
        'Siklusmu rata-rata {v} hari, lebih pendek dari 21 hari. Haid datang lebih sering dari biasanya.',
        'ct_cl_long_desc':
        'Siklusmu rata-rata {v} hari, lebih panjang dari 35 hari. Haid datang lebih jarang dari biasanya.',
        'ct_cl_typ_desc':
        'Siklusmu rata-rata {v} hari, masih dalam rentang umum 21 sampai 35 hari.',
        'ct_regularity': 'Keteraturan',
        'ct_reg_ok_one':
        'Siklusmu hanya berbeda {n} hari, jadi prediksi seharusnya cukup bisa diandalkan.',
        'ct_reg_ok_many':
        'Siklusmu hanya berbeda {n} hari, jadi prediksi seharusnya cukup bisa diandalkan.',
        'ct_reg_irr_desc':
        'Siklusmu berbeda {n} hari. Anggap prediksi sebagai perkiraan dan terus catat setiap haid.',
        'ct_reg_told_desc':
        'Kamu bilang siklusmu tidak teratur. Anggap prediksi sebagai perkiraan dan terus mencatat.',
        'ct_reg_none_desc':
        'Lunary butuh minimal 3 siklus yang tercatat untuk mengetahui seberapa teratur siklusmu.',
        'ct_period_duration': 'Lama haid',
        'ct_pd_none_desc':
        'Selesaikan satu periode haid di Kalender, atau isi lama haidmu di Siklus dan ovulasi.',
        'ct_pd_short_desc':
        'Haidmu rata-rata {v} hari, lebih pendek dari rentang umum 3 sampai 7 hari.',
        'ct_pd_long_desc':
        'Haidmu rata-rata {v} hari, lebih panjang dari rentang umum 3 sampai 7 hari.',
        'ct_pd_typ_desc':
        'Haidmu rata-rata {v} hari, masih dalam rentang umum 3 sampai 7 hari.',
        'ct_src_cycles_one': 'Berdasarkan {n} siklus yang tercatat',
        'ct_src_cycles_many': 'Berdasarkan {n} siklus yang tercatat',
        'ct_src_survey': 'Berdasarkan survei / pengaturan siklusmu',
        'ct_head_none': 'Tipe siklusmu akan muncul di sini',
        'ct_sub_none': 'Catat haidmu di Kalender untuk memulai.',
        'ct_head_good': 'Siklusmu tampak umum',
        'ct_sub_good_more':
        'Semua yang bisa kami ukur masih dalam rentang umum. Catat lebih banyak siklus untuk gambaran yang lebih lengkap.',
        'ct_sub_good': 'Semuanya masih dalam rentang umum.',
        'ct_head_var': 'Siklusmu memiliki beberapa variasi',
        'ct_sub_var':
        'Variasi itu wajar. Terus mencatat agar Lunary bisa mempelajari polamu.',
        'ct_disclaimer':
        'Ini informasi umum berdasarkan yang kamu catat, bukan diagnosis. Jika siklusmu berubah mendadak, perdarahan sangat banyak, atau nyeri hebat, konsultasikan ke dokter.',
        'ct_typical_range': 'Umum: {a} sampai {b} hari',
        'ct_guide_title': 'Kenali tipenya',
        'ct_guide_sub': 'Panduan singkat untuk istilah di atas',
        'ct_g1_t': 'Siklus umum',
        'ct_g1_d': '21 sampai 35 hari dari hari pertama haid sampai hari pertama haid berikutnya.',
        'ct_g2_t': 'Siklus pendek',
        'ct_g2_d': 'Kurang dari 21 hari. Bisa terjadi di masa remaja atau saat ada perubahan hormon.',
        'ct_g3_t': 'Siklus panjang',
        'ct_g3_d':
        'Lebih dari 35 hari. Stres, perubahan berat badan, PCOS, atau masalah tiroid bisa menjadi faktornya.',
        'ct_g4_t': 'Siklus tidak teratur',
        'ct_g4_d': 'Panjang siklus berbeda lebih dari sekitar 7 hari dari bulan ke bulan.',
        'ct_g5_t': 'Haid pendek',
        'ct_g5_d':
        'Perdarahan kurang dari 3 hari. Sering tidak berbahaya, tapi sampaikan ke dokter kalau ini hal baru bagimu.',
        'ct_g6_t': 'Haid panjang',
        'ct_g6_d':
        'Perdarahan lebih dari 7 hari. Perlu diperiksakan ke dokter kalau terjadi berulang kali.',

      'tracker_temperature': 'Suhu Basal (BBT)',
      'tracker_weight': 'Berat Badan',
      'tracker_water': 'Air Minum',
      'tracker_sleep': 'Tidur',

      'mshort_1': 'Jan', 'mshort_2': 'Feb', 'mshort_3': 'Mar',
      'mshort_4': 'Apr', 'mshort_5': 'Mei', 'mshort_6': 'Jun',
      'mshort_7': 'Jul', 'mshort_8': 'Agu', 'mshort_9': 'Sep',
      'mshort_10': 'Okt', 'mshort_11': 'Nov', 'mshort_12': 'Des',

      'tracker_water_sub': 'Berapa banyak air yang kamu minum setiap hari',

      'art_min_read': '{n} menit baca',
      'art_read_next': 'Baca Selanjutnya',
      'art_disclaimer':
      'Ini adalah informasi umum, bukan saran medis. Jika gejala berlanjut atau terasa parah, konsultasikan ke dokter.',

      'ai_subtitle': 'Edukasi siklus • bukan saran medis',
      'ai_hint': 'Tanya Lunary AI...',
      'ai_welcome':
      "Hai {name}! Aku Lunary AI 🌙\n\nTanyakan apa saja tentang siklus, gejala, nutrisi, atau moodmu. Ketuk salah satu saran di bawah untuk memulai.",
      'ai_sug_phase': 'Aku di fase apa?',
      'ai_sug_next': 'Kapan haid berikutnya?',
      'ai_sug_fertile': 'Apakah aku sedang subur?',
      'ai_sug_cramps': 'Cara meredakan kram?',
      'ai_sug_food': 'Makanan untuk fasemu',
      'ai_sug_mood': 'Bantu atasi mood swing',

      'ai_tip_period': 'Istirahatlah saat perlu, tetap hangat, dan makan makanan kaya zat besi seperti bayam dan lentil.',
      'ai_tip_follicular': 'Energimu sedang naik. Ini waktu yang tepat untuk berolahraga dan memulai hal baru.',
      'ai_tip_fertile': 'Kamu sedang di masa subur, dan energimu biasanya sedang di puncaknya.',
      'ai_tip_luteal': 'Progesteron sedang lebih tinggi. Utamakan tidur, camilan kaya magnesium, dan olahraga ringan.',
      'ai_tip_none': 'Catat haidmu di tab Kalender agar aku bisa mempersonalisasi jawabanku.',

      'ai_phase_nodata': 'Aku belum punya data siklusmu. Catat haidmu di tab Kalender dan aku akan memberi tahu kamu sedang di fase apa.',
      'ai_phase_now': 'Saat ini kamu berada di {phase}, hari ke-{day} siklusmu.\n\n{tip}',
      'ai_next_nodata': 'Aku belum bisa memprediksi haid berikutnya. Catat dulu haid terakhirmu di tab Kalender.',
      'ai_next_today': 'Haid berikutnya diperkirakan datang hari ini. Siapkan perlengkapanmu dan santai saja 💜',
      'ai_next_in_one': 'Haid berikutnya diprediksi sekitar {n} hari lagi. Prediksi makin akurat seiring banyaknya siklus yang kamu catat.',
      'ai_next_in_many': 'Haid berikutnya diprediksi sekitar {n} hari lagi. Prediksi makin akurat seiring banyaknya siklus yang kamu catat.',
      'ai_fertile_nodata': 'Catat haidmu dulu, lalu aku bisa memperkirakan masa suburmu.',
      'ai_fertile_yes': 'Ya, kamu sedang di masa subur sekarang, jadi peluang hamil tinggi. Ovulasi biasanya terjadi di sekitar pertengahan masa subur.',
      'ai_fertile_no': 'Kamu sedang di {phase}, jadi peluang hamil saat ini rendah. Ingat, ini hanya perkiraan, bukan metode kontrasepsi.',
      'ai_cramps':
      "Untuk meredakan kram haid, kamu bisa mencoba:\n\n• Kompres hangat di perut bagian bawah selama 15–20 menit\n• Teh jahe atau chamomile hangat\n• Peregangan lembut seperti Child's Pose atau Cat-Cow\n• Tetap terhidrasi\n\nJika nyerinya hebat atau mengganggu aktivitas sehari-hari, segera periksakan ke dokter.",
      'ai_food_period': 'Saat haid, fokus pada zat besi: bayam, daging tanpa lemak, lentil, dan telur. Padukan dengan vitamin C (jeruk, tomat) untuk membantu penyerapan.',
      'ai_food_follicular': 'Di fase folikuler, pilih sayuran segar, biji-bijian utuh, dan makanan fermentasi untuk mendukung kenaikan estrogen.',
      'ai_food_fertile': 'Di sekitar ovulasi, makanan ringan dan kaya serat cocok untukmu: sayuran hijau, buah beri, kacang-kacangan, dan banyak air putih.',
      'ai_food_luteal': 'Di fase luteal, magnesium sangat membantu: cokelat hitam, pisang, alpukat, dan kacang-kacangan. Kurangi kafein dan gula untuk meredakan PMS.',
      'ai_food_none': 'Piring seimbang dengan zat besi, magnesium, dan omega-3 (salmon, biji chia) mendukung siklusmu. Catat haidmu dan aku bisa menyesuaikannya dengan fasemu.',
      'ai_mood':
      'Perubahan hormon bisa sangat memengaruhi moodmu, dan apa yang kamu rasakan itu wajar 💜\n\n• Jalan kaki 20 menit untuk meningkatkan endorfin\n• Batasi kafein dan gula\n• Usahakan tidur 7–8 jam\n• Menulis jurnal atau bercerita ke orang yang kamu percaya\n\nJika mood buruk berlangsung berminggu-minggu, pertimbangkan untuk berbicara dengan tenaga profesional.',
      'ai_exercise':
      'Sesuaikan olahragamu dengan fasemu:\n\n• Haid: yoga lembut atau jalan kaki\n• Folikuler: latihan kekuatan dan kardio\n• Subur: olahraga berenergi tinggi\n• Luteal: pilates, berenang, atau kardio ringan\n\nSaat ini ({phase}): {tip}',
      'ai_sleep': 'Merasa lelah itu umum, terutama saat haid dan di akhir fase luteal. Jaga jadwal tidur yang teratur, hindari layar sebelum tidur, dan makan makanan kaya zat besi. Jika kamu merasa sangat kelelahan, dokter bisa memeriksa kemungkinan kekurangan zat besi.',
      'ai_hello': 'Hai {name}! 🌙 Aku di sini kapan pun kamu butuh. Tanyakan soal fasemu, prediksi haid, kram, makanan, atau moodmu.',
      'ai_fallback': 'Pertanyaan bagus! Aku masih belajar, jadi jawabanku masih simulasi untuk saat ini. Coba tanya soal fasemu, haid berikutnya, masa subur, kram, nutrisi, atau mood.',

      'ob_welcome': 'Senang bertemu denganmu!',
      'ob_welcome_name': 'Senang bertemu denganmu, {name}!',
      'ob_welcome_sub': 'Yuk sesuaikan Lunary dengan siklusmu.',
      'ob_year_title': 'Catat tahun lahirmu agar prediksi lebih akurat',
      'ob_next': 'Lanjut',
      'ob_skip': 'Lewati',
      'ob_continue': 'Lanjutkan',
      'ob_goals_title': 'Apa yang bisa kami bantu?',
      'ob_goals_sub': 'Pilih sebanyak yang kamu mau.',
      'ob_goal_get_pregnant': 'Program hamil',
      'ob_goal_already_pregnant': 'Aku sudah hamil',
      'ob_goal_track_period': 'Melacak haidku',
      'ob_goal_wellbeing': 'Meningkatkan kesejahteraanku',
      'ob_goal_weight': 'Mengelola berat badanku',
      'ob_goal_sex_life': 'Meningkatkan kehidupan seksku',
      'ob_goal_discharge': 'Memahami keputihanku',
      'ob_goal_contraception': 'Mengenal kontrasepsi',
      'ob_ready_text': 'Siap mulai memprioritaskan kesehatanmu bersama Lunary?',
      'ob_ready_btn': 'Aku siap',
      'ob_feel_sub': 'Siklusmu bisa memengaruhi perasaanmu.',
      'ob_feel_title': 'Bagaimana perasaanmu hari ini?',
      'ob_feel_title_name': '{name}, bagaimana perasaanmu hari ini?',
      'ob_select_symptoms': 'Pilih gejalamu',
      'ob_sym_cramps': 'Kram',
      'ob_sym_fatigue': 'Kelelahan',
      'ob_sym_bloating': 'Perut kembung',
      'ob_sym_tender_breasts': 'Payudara nyeri',
      'ob_sym_backache': 'Nyeri punggung',
      'ob_sym_none': 'Tidak ada',
      'ob_height_title': 'Berapa tinggi badanmu?',
      'ob_height_sub': 'Menambahkan tinggi badan membantu kami meningkatkan prediksi siklusmu.',
      'ob_weight_title': 'Berapa berat badanmu?',
      'ob_weight_sub': 'Berat badanmu membantu kami mempersonalisasi wawasanmu. Kamu bisa mengubahnya kapan saja.',
      'ob_metric': 'Metrik (cm, kg)',
      'ob_imperial': 'Imperial (ft, lb)',
      'ob_commit_title': 'Buat Lunary bekerja untukmu',
      'ob_commit_sub': 'Pahami siklusmu, kenali tubuhmu lebih baik, dan bersiaplah untuk apa pun.',
      'ob_commit_hint': 'Ketuk dan tahan logo Lunary untuk berkomitmen.',
      'ob_commit_welcome': 'Selamat datang di Lunary!',

      'sv_date_title': 'Kapan haid terakhirmu dimulai?',
      'sv_date_sub': 'Pilih hari pertama haid terakhirmu.',
      'sv_no_date': 'Belum ada tanggal dipilih',
      'sv_selected': 'Dipilih: {date}',
      'sv_date_hint': 'Perkiraan tanggal juga tidak apa-apa. Kamu bisa mengoreksinya kapan saja di tab Kalender.',
      'sv_finish': 'Selesai',
      'sv_dont_remember': 'Aku tidak ingat',
      'sv_not_sure': 'Aku tidak yakin',
      'sv_irregular': 'Siklusku tidak teratur',
      'sv_cat_shorter': 'Lebih pendek',
      'sv_cat_typical': 'Umum',
      'sv_cat_longer': 'Lebih panjang',
      'sv_range': '{a}–{b} hari',
      'sv_range_plus': '{a}+ hari',
      'sv_n_day': '{n} hari',
      'sv_p_title': 'Berapa lama haidmu biasanya berlangsung?',
      'sv_p_sub': 'Pilih opsi yang paling mendekati, lalu sesuaikan angkanya di bawah.',
      'sv_p_tip': 'Kebanyakan haid berlangsung 3 sampai 7 hari. Sedikit lebih pendek atau lebih panjang juga tidak apa-apa.',
      'sv_p_warn': 'Perdarahan lebih dari 8 hari sebaiknya disampaikan ke dokter.',
      'sv_c_title': 'Berapa panjang siklus haidmu?',
      'sv_c_sub': 'Hitung dari hari pertama satu haid sampai hari pertama haid berikutnya.',
      'sv_c_tip': 'Siklus umum berkisar 25 sampai 35 hari. Tidak yakin? Ketuk "Aku tidak yakin" dan Lunary akan belajar dari catatanmu.',
      'sv_c_warn': 'Siklus yang lebih pendek dari 21 hari atau lebih panjang dari 35 hari bisa saja normal untukmu, tapi sampaikan ke dokter jika terus terjadi.',

      'au_login_title': 'Masuk',
      'au_login_btn': 'Masuk',
      'au_signup': 'Daftar',
      'au_email': 'Email',
      'au_password': 'Kata sandi',
      'au_email_hint': 'Masukkan emailmu',
      'au_password_hint': 'Masukkan kata sandimu',
      'au_forgot': 'Lupa kata sandi?',
      'au_or_continue': 'atau lanjutkan dengan',
      'au_no_account': 'Belum punya akun?',
      'au_have_account': 'Sudah punya akun?',
      'au_name': 'Nama',
      'au_name_hint': 'Masukkan namamu',
      'au_create_pw_hint': 'Buat kata sandi',
      'au_confirm_pw': 'Konfirmasi Kata Sandi',
      'au_confirm_pw_hint': 'Konfirmasi kata sandimu',
      'au_err_fill': 'Harap isi semua kolom!',
      'au_err_email': 'Masukkan alamat email yang valid',
      'au_err_email_fmt': 'Format email tidak valid',
      'au_err_name_len': 'Nama minimal 3 karakter',
      'au_err_pw_len': 'Kata sandi minimal 6 karakter',
      'au_err_pw_match': 'Kata sandi tidak cocok!',
      'au_reset_title': 'Atur ulang kata sandi',
      'au_reset_body': 'Masukkan emailmu dan kami akan mengirim tautan untuk mengatur ulang kata sandimu.',
      'au_send_link': 'Kirim tautan',
      'au_reset_sent': 'Jika email itu terdaftar, tautan pengaturan ulang sudah dikirim. Periksa kotak masuk dan folder spam-mu.',
      'au_coming_soon': 'Login {provider} segera hadir',


      'tracker_temperature_sub': 'Your basal body temperature over time',
      'tracker_weight_sub': 'Your weight over time',
      'tracker_sleep_sub': 'Hours of sleep each night',

      "ai_typing": "Lunary AI sedang mengetik...",
      "ai_error": "Maaf, terjadi kesalahan. Silakan coba lagi.",
      "ai_disclaimer": "Lunary AI memberi informasi umum, bukan nasihat medis. Konsultasikan masalah kesehatan ke tenaga kesehatan.",
    },
  };
}

/// Cara pakai di widget: context.tr('key') atau context.tr('day_n', {'n': '5'})
extension AppTr on BuildContext {
  /// Dipakai di dalam build(): widget otomatis dibangun ulang saat bahasa berganti.
  String tr(String key, [Map<String, String>? args]) =>
      AppStrings.get(watch<LocaleController>().code, key, args);

  /// Dipakai di dalam callback (onTap, dll.), tidak ikut memantau perubahan.
  String trRead(String key, [Map<String, String>? args]) =>
      AppStrings.get(read<LocaleController>().code, key, args);

  String phaseLabel(CyclePhase phase) => tr('phase_${phase.name}');
  String monthName(int month) => tr('month_$month');

  /// Pakai terjemahan kalau ada, kalau tidak pakai teks asli.
  String trOr(String key, String fallback) {
    final value = tr(key);
    return value == key ? fallback : value;
  }
}