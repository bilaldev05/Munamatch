import 'package:go_router/go_router.dart';
import 'package:munamatch/view/auth/email_input_screen.dart';
import 'package:munamatch/view/auth/otp_verification.dart';
import 'package:munamatch/view/auth/verification_code_screen.dart';
import 'package:munamatch/view/auth/welcome_muna.dart';
import 'package:munamatch/view/auth/welcome_screen.dart';
import 'package:munamatch/view/info/add_more_photos.dart';
import 'package:munamatch/view/info/add_photo_screen.dart';
import 'package:munamatch/view/info/alcohol_screen.dart';
import 'package:munamatch/view/info/bio_screen.dart';
import 'package:munamatch/view/info/birthdate_screen.dart';
import 'package:munamatch/view/info/born_muslim.dart';
import 'package:munamatch/view/info/children_screen.dart';
import 'package:munamatch/view/info/dress_details.dart';
import 'package:munamatch/view/info/education_level_screen.dart';
import 'package:munamatch/view/info/enable_location.dart';
import 'package:munamatch/view/info/ethnicity_screen.dart';
import 'package:munamatch/view/info/face_verification_screen.dart';
import 'package:munamatch/view/info/gender_selection.dart';
import 'package:munamatch/view/info/growup_location.dart';
import 'package:munamatch/view/info/halal_food.dart';
import 'package:munamatch/view/info/height_selection.dart';
import 'package:munamatch/view/info/hide_contacts_screen.dart';
import 'package:munamatch/view/info/interests_screen.dart';
import 'package:munamatch/view/info/martial_status.dart';
import 'package:munamatch/view/info/move_abroad.dart';
import 'package:munamatch/view/info/name_input_screen.dart';
import 'package:munamatch/view/info/nationality_screen.dart';
import 'package:munamatch/view/info/notification_screen.dart';
import 'package:munamatch/view/info/personality_traits.dart';
import 'package:munamatch/view/info/profession_selection_screen.dart';
import 'package:munamatch/view/info/profile_review.dart';
import 'package:munamatch/view/info/promise_screen.dart';
import 'package:munamatch/view/info/purpose_screen.dart';
import 'package:munamatch/view/auth/verify_phone_screen.dart';
import 'package:munamatch/view/info/religion_practice.dart';
import 'package:munamatch/view/info/smoke_screen.dart';
import 'package:munamatch/view/info/welcome_couple_sceen.dart';
import 'package:munamatch/view/profile/browse_pause.dart';
import 'package:munamatch/view/profile/chaperone_screen.dart';
import 'package:munamatch/view/profile/chat_detail.dart';
import 'package:munamatch/view/profile/chat_screen.dart';
import 'package:munamatch/view/profile/children_selection.dart';
import 'package:munamatch/view/profile/create_post.dart';
import 'package:munamatch/view/profile/enable_chaperone.dart';
import 'package:munamatch/view/profile/explore_screen.dart';
import 'package:munamatch/view/profile/filter_screen.dart';
import 'package:munamatch/view/profile/grewup_screen.dart';
import 'package:munamatch/view/profile/id_verification.dart';
import 'package:munamatch/view/profile/interest_selection.dart';
import 'package:munamatch/view/profile/languages_screen.dart';
import 'package:munamatch/view/profile/living_arrangements.dart';
import 'package:munamatch/view/profile/location_selection.dart';
import 'package:munamatch/view/profile/marriage_intention.dart';
import 'package:munamatch/view/profile/match_success_screen.dart';
import 'package:munamatch/view/profile/muna_social.dart';
import 'package:munamatch/view/profile/profession_screen.dart';
import 'package:munamatch/view/profile/profile_card.dart';
import 'package:munamatch/view/profile/profile_preview.dart';
import 'package:munamatch/view/profile/report_screen.dart';
import 'package:munamatch/view/profile/sect_selection.dart';
import 'package:munamatch/view/profile/settings.dart';
import 'package:munamatch/view/profile/tagline_screen.dart';
import 'package:munamatch/view/profile/view_profile_screen.dart';

final GoRouter router = GoRouter(
  routes: [
    GoRoute(path: '/', builder: (context, state) => const WelcomeScreen()),
    GoRoute(
      path: '/email-input',
      name: 'emailInput',
      builder: (context, state) => const EmailInputScreen(),
    ),
    GoRoute(
      path: '/verification-code',
      name: 'Verification',
      builder: (context, state) => const VerificationCodeScreen(),
    ),
    GoRoute(
      path: '/welcome-muna',
      name: 'Welcome',
      builder: (context, state) => const WelcomeMuna(),
    ),
    GoRoute(
      path: '/gender-selection',
      name: 'gender',
      builder: (context, state) => const GenderSelectionScreen(),
    ),
    GoRoute(
      path: '/name-input',
      name: 'name',
      builder: (context, state) => const NameInputScreen(),
    ),
    GoRoute(
      path: '/birthdate-input',
      name: 'birthdate',
      builder: (context, state) => const BirthDateInputScreen(),
    ),
    GoRoute(
      path: '/purpose-selection',
      name: 'purpose',
      builder: (context, state) => const PurposeSelectionScreen(),
    ),
    GoRoute(
      path: '/welcome-couple',
      name: 'couple',
      builder: (context, state) => const WelcomeCoupleScreen(),
    ),
    GoRoute(
      path: '/profession-selection',
      name: 'profession',
      builder: (context, state) => const ProfessionSelectionScreen(),
    ),
    GoRoute(
      path: '/education-level',
      name: 'education',
      builder: (context, state) => const EducationLevelScreen(),
    ),
    GoRoute(
      path: '/hide_contact',
      name: 'contact',
      builder: (context, state) => const HideContactsScreen(),
    ),
    GoRoute(
      path: '/notification_permission',
      name: 'notification',
      builder: (context, state) => const NotificationPermissionScreen(),
    ),
    GoRoute(
      path: '/profile_photo',
      name: 'profile',
      builder: (context, state) => const AddProfilePhotoScreen(),
    ),
    GoRoute(
      path: '/face_verification',
      name: 'verification',
      builder: (context, state) => const FaceVerificationScreen(),
    ),
    GoRoute(
      path: '/more_photos',
      name: 'photos',
      builder: (context, state) => const AddMorePhotosScreen(),
    ),
    GoRoute(
      path: '/verify_phone',
      name: 'phone',
      builder: (context, state) => const VerifyPhoneNumberScreen(),
    ),
    GoRoute(
      path: '/otp_verification',
      name: 'otp',
      builder: (context, state) => const OtpVerificationScreen(),
    ),
    GoRoute(
      path: '/nationality_selection',
      name: 'nationality',
      builder: (context, state) => const NationalityScreen(),
    ),
    GoRoute(
      path: '/growup_location',
      name: 'growup',
      builder: (context, state) => const GrowUpLocationScreen(),
    ),
    GoRoute(
      path: '/ethnicity_selection',
      name: 'ethnicity',
      builder: (context, state) => const EthnicityScreen(),
    ),
    GoRoute(
      path: '/height_selection',
      name: 'height',
      builder: (context, state) => const HeightSelectionScreen(),
    ),
    GoRoute(
      path: '/martial_status',
      name: 'martial',
      builder: (context, state) => const MaritalStatusScreen(),
    ),
    GoRoute(
      path: '/dress_details',
      name: 'dress',
      builder: (context, state) => const DressDetailsScreen(),
    ),
    GoRoute(
      path: '/religion_practice',
      name: 'religion',
      builder: (context, state) => const ReligionPracticeScreen(),
    ),
    GoRoute(
      path: '/halal_food',
      name: 'food',
      builder: (context, state) => const HalalFoodScreen(),
    ),
    GoRoute(
      path: '/smoke_screen',
      name: 'smoke',
      builder: (context, state) => const SmokeScreen(),
    ),
    GoRoute(
      path: '/alcohol_screen',
      name: 'alcohol',
      builder: (context, state) => const AlcoholScreen(),
    ),
    GoRoute(
      path: '/children_screen',
      name: 'children',
      builder: (context, state) => const ChildrenScreen(),
    ),
    GoRoute(
      path: '/move_abroad',
      name: 'abroad',
      builder: (context, state) => const MoveAbroadScreen(),
    ),
    GoRoute(
      path: '/born_muslim',
      name: 'muslim',
      builder: (context, state) => const BornMuslim(),
    ),
    GoRoute(
      path: '/interests_screen',
      name: 'interests',
      builder: (context, state) => const InterestsScreen(),
    ),
    GoRoute(
      path: '/personality_traits',
      name: 'personality',
      builder: (context, state) => const PersonalityTraitsScreen(),
    ),
    GoRoute(
      path: '/bio_screen',
      name: 'bio',
      builder: (context, state) => const BioScreen(),
    ),
    GoRoute(
      path: '/promise_screen',
      name: 'promise',
      builder: (context, state) => const PromiseScreen(),
    ),
    GoRoute(
      path: '/profile_review',
      name: 'review',
      builder: (context, state) => const ProfileReviewScreen(),
    ),
    GoRoute(
      path: '/location_enable',
      name: 'enable',
      builder: (context, state) => const EnableLocationScreen(),
    ),
    GoRoute(
      path: '/profile_card',
      name: 'card',
      builder: (context, state) => const ProfileCardScreen(),
    ),
    GoRoute(
      path: '/explore_screen',
      name: 'explore',
      builder: (context, state) => const ExploreScreen(),
    ),
    GoRoute(
      path: '/user_profile',
      name: 'user',
      builder: (context, state) => const ProfileScreen(),
    ),
    GoRoute(
      path: '/chat_screen',
      name: 'chat',
      builder: (context, state) => const ChatScreen(),
    ),
    GoRoute(
      path: '/chat_detail',
      name: 'detail',
      builder: (context, state) => const ChatDetailScreen(),
    ),
    GoRoute(
      path: '/report_user',
      name: 'report',
      builder: (context, state) => const ReportUserScreen(),
    ),
    GoRoute(
      path: '/profile_preview',
      name: 'preview',
      builder: (context, state) => const ProfilePreviewScreen(),
    ),
    GoRoute(
      path: '/filter_screen',
      name: 'filter',
      builder: (context, state) => const FiltersScreen(),
    ),
    GoRoute(
      path: '/id_verification',
      name: 'idverification',
      builder: (context, state) => const IdVerificationScreen(),
    ),
    GoRoute(
      path: '/marriage_intention',
      name: 'intention',
      builder: (context, state) => const MarriageIntentionScreen(),
    ),
    GoRoute(
      path: '/living_arrangements',
      name: 'arrangements',
      builder: (context, state) => const LivingArrangementsScreen(),
    ),
    GoRoute(
      path: '/tagline_screen',
      name: 'tagline',
      builder: (context, state) => const TaglineScreen(),
    ),
    GoRoute(
      path: '/languages_screen',
      name: 'languages',
      builder: (context, state) => const LanguagesScreen(),
    ),
    GoRoute(
      path: '/sect_screen',
      name: 'sect',
      builder: (context, state) => const SectSelectionScreen(),
    ),
    GoRoute(
      path: '/location_selection',
      name: 'locationselection',
      builder: (context, state) => const LocationSelectionScreen(),
    ),
    GoRoute(
      path: '/grew_up',
      name: 'grewup',
      builder: (context, state) => const GrewUpInScreen(),
    ),
    GoRoute(
      path: '/children',
      name: 'child',
      builder: (context, state) => const ChildrenSelectionScreen(),
    ),
    GoRoute(
      path: '/profession',
      name: 'professionselection',
      builder: (context, state) => const ProfessionScreen(),
    ),
    GoRoute(
      path: '/interest_selection',
      name: 'interestselection',
      builder: (context, state) => const InterestsSelectionScreen(),
    ),
    GoRoute(
      path: '/match_success',
      name: 'matchsuccess',
      builder: (context, state) => const MatchSuccessScreen(),
    ),
    GoRoute(
      path: '/browse_pause',
      name: 'pause',
      builder: (context, state) => const BrowsePauseScreen(),
    ),
    GoRoute(
      path: '/chaperone_screen',
      name: 'chaperone',
      builder: (context, state) => const ChaperoneScreen(),
    ),
    GoRoute(
      path: '/enable_chaperone',
      name: 'enablechaperone',
      builder: (context, state) => const EnableChaperone(),
    ),
    GoRoute(
      path: '/muna_social',
      name: 'munasocial',
      builder: (context, state) => const MunaSocialScreen(),
    ),
    GoRoute(
      path: '/create_post',
      name: 'post',
      builder: (context, state) => const CreatePostScreen(),
    ),
    GoRoute(
      path: '/settings',
      name: 'settings',
      builder: (context, state) => const SettingsScreen(),
    ),
  ],
);
