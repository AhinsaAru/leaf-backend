TRUNCATE `localizations`;

-- Common keys used across the application
INSERT INTO `localizations` (`lang`, `key`, `value`) VALUES
        ('en', 'yes', 'Yes'), ('si', 'yes', 'ඔව්'), ('ta', 'yes', 'ஆம்'),
        ('en', 'no', 'No'), ('si', 'no', 'නැත'), ('ta', 'no', 'இல்லை'),
        ('en', 'ok', 'OK'), ('si', 'ok', 'හරි'), ('ta', 'ok', 'சரி'),
        ('en', 'cancel', 'Cancel'), ('si', 'cancel', 'අවලංගු කරන්න'), ('ta', 'cancel', 'ரத்து செய்'),
        ('en', 'loading', 'Loading...'), ('si', 'loading', 'ඉදිරියට පෙනී යමින්...'), ('ta', 'loading', 'செயல்படுத்துகிறது...'),
        ('en', 'error', 'Error'), ('si', 'error', 'දෝෂයක්'), ('ta', 'error', 'பிழை'),
        ('en', 'success', 'Success'), ('si', 'success', 'සාර්ථකයි'), ('ta', 'success', 'வெற்றி'),
        ('en', 'warning', 'Warning'), ('si', 'warning', 'අවවාදය'), ('ta', 'warning', 'எச்சரிக்கை'),
        ('en', 'info', 'Info'), ('si', 'info', 'තොරතුරු'), ('ta', 'info', 'தகவல்'),
        ('en', 'confirm', 'Confirm'), ('si', 'confirm', 'තහවුරු කරන්න'), ('ta', 'confirm', 'உறுதிப்படுத்தவும்'),
        ('en', 'category', 'Category'), ('si', 'category', 'ප්‍රවර්ගය'), ('ta', 'category', 'வகை'),
        ('en', 'categories', 'Categories'), ('si', 'categories', 'ප්‍රවර්ග'), ('ta', 'categories', 'வகைகள்'),
        ('en', 'close', 'Close'), ('si', 'close', 'වසන්න'), ('ta', 'close', 'மூடு'),
        ('en', 'continue', 'Continue'), ('si', 'continue', 'ඉදිරියට'), ('ta', 'continue', 'தொடரவும்'),
        ('en', 'previous', 'Previous'), ('si', 'previous', 'පෙර'), ('ta', 'previous', 'முந்தைய'),
        ('en', 'back', 'Back'), ('si', 'back', 'පසුබට'), ('ta', 'back', 'பின்னுக்கு'),
        ('en', 'next', 'Next'), ('si', 'next', 'ඊළඟ'), ('ta', 'next', 'அடுத்தது'),
        ('en', 'save', 'Save'), ('si', 'save', 'සුරකින්න'), ('ta', 'save', 'சேமி'),
        ('en', 'delete', 'Delete'), ('si', 'delete', 'මකන්න'), ('ta', 'delete', 'நீக்கு'),
        ('en', 'edit', 'Edit'), ('si', 'edit', 'සංස්කරණය කරන්න'), ('ta', 'edit', 'திருத்து'),
        ('en', 'view', 'View'), ('si', 'view', 'පෙන්වන්න'), ('ta', 'view', 'காண்க'),
        ('en', 'home', 'Home'), ('si', 'home', 'මුල් පිටුව'), ('ta', 'home', 'முகப்பு'),
        ('en', 'viewAll', 'View All'), ('si', 'viewAll', 'සියල්ල පෙන්වන්න'), ('ta', 'viewAll', 'அனைத்தையும் காண்க'),
        ('en', 'refresh', 'Refresh'), ('si', 'refresh', 'නවීකරණය කරන්න'), ('ta', 'refresh', 'மீட்டமை'),
        ('en', 'search', 'Search'), ('si', 'search', 'සොයන්න'), ('ta', 'search', 'தேடு'),
        ('en', 'filter', 'Filter'), ('si', 'filter', 'පෙරහන'), ('ta', 'filter', 'வடிகட்டி'),
        ('en', 'reset', 'Reset'), ('si', 'reset', 'نوවීකරණය කරන්න'), ('ta', 'reset', 'மீட்டமை');

INSERT INTO `localizations` (`lang`, `key`, `value`)
VALUES ('en', 'apply', 'Apply'),
       ('si', 'apply', 'අයදුම් කරන්න'),
       ('ta', 'apply', 'பயன்படுத்து');
INSERT INTO `localizations` (`lang`, `key`, `value`)
VALUES ('en', 'select', 'Select'),
       ('si', 'select', 'තෝරන්න'),
       ('ta', 'select', 'தேர்ந்தெடுக்கவும்');
INSERT INTO `localizations` (`lang`, `key`, `value`)
VALUES ('en', 'upload', 'Upload'),
       ('si', 'upload', 'උඩුගත කරන්න'),
       ('ta', 'upload', 'பதிவேற்றம் செய்');
INSERT INTO `localizations` (`lang`, `key`, `value`)
VALUES ('en', 'download', 'Download'),
       ('si', 'download', 'බාගන්න'),
       ('ta', 'download', 'பதிவிறக்கவும்');
INSERT INTO `localizations` (`lang`, `key`, `value`)
VALUES ('en', 'settings', 'Settings'),
       ('si', 'settings', 'සැකසුම්'),
       ('ta', 'settings', 'அமைப்புகள்');
INSERT INTO `localizations` (`lang`, `key`, `value`)
VALUES ('en', 'help', 'Help'),
       ('si', 'help', 'උදව්'),
       ('ta', 'help', 'உதவி');
INSERT INTO `localizations` (`lang`, `key`, `value`)
VALUES ('en', 'about', 'About'),
       ('si', 'about', 'පිළිබඳව'),
       ('ta', 'about', 'பற்றி');
INSERT INTO `localizations` (`lang`, `key`, `value`)
VALUES ('en', 'dashboard', 'Dashboard'),
       ('si', 'dashboard', 'පාලක පුවරුව'),
       ('ta', 'dashboard', 'அமைப்புப் பலகை');
INSERT INTO `localizations` (`lang`, `key`, `value`)
VALUES ('en', 'Rs', 'Rs.'),
       ('si', 'Rs', 'රු.'),
       ('ta', 'Rs', 'ரூ.');
INSERT INTO `localizations` (`lang`, `key`, `value`)
VALUES ('en', 'qty', 'Qty.'),
       ('si', 'qty', 'ප්‍රමාණය.'),
       ('ta', 'qty', 'அளவு.');

/* Login */

INSERT INTO `localizations` (`lang`, `key`, `value`)
VALUES ('en', 'welcome', 'Welcome back'),
       ('si', 'welcome', 'ආයුබෝවන්'),
       ('ta', 'welcome', 'வரவேற்கிறேன்');
INSERT INTO `localizations` (`lang`, `key`, `value`)
VALUES ('en', 'loginDesc', 'Login to your {{appName}} account'),
       ('si', 'loginDesc', '{{appName}} ගිණුමට පිවිසෙන්න'),
       ('ta', 'loginDesc', '{{appName}} கணக்கில் உள்நுழைக');
INSERT INTO `localizations` (`lang`, `key`, `value`)
VALUES ('en', 'email', 'Email'),
       ('si', 'email', 'විද්‍යුත් තැපෑල'),
       ('ta', 'email', 'மின்னஞ்சல்');
INSERT INTO `localizations` (`lang`, `key`, `value`)
VALUES ('en', 'password', 'Password'),
       ('si', 'password', 'මුරපදය'),
       ('ta', 'password', 'கடவுச்சொல்');
INSERT INTO `localizations` (`lang`, `key`, `value`)
VALUES ('en', 'login', 'Login'),
       ('si', 'login', 'පිවිසෙන්න'),
       ('ta', 'login', 'உள்நுழைக');
INSERT INTO `localizations` (`lang`, `key`, `value`)
VALUES ('en', 'forgotPassword', 'Forgot your password?'),
       ('si', 'forgotPassword', 'මුරපදය අමතක වුණාද?'),
       ('ta', 'forgotPassword', 'கடவுச்சொல் மறந்துவிட்டீர்களா?');
INSERT INTO `localizations` (`lang`, `key`, `value`)
VALUES ('en', 'dontHaveAccount', 'Don\'t have an account?'),
       ('si', 'dontHaveAccount', 'ගිණුමක් නැද්ද?'),
       ('ta', 'dontHaveAccount', 'கணக்கு இல்லை?');
INSERT INTO `localizations` (`lang`, `key`, `value`)
VALUES ('en', 'invalidCredentials', 'Invalid email or password. Please try again.'),
       ('si', 'invalidCredentials', 'වලංගු නොවන විද්‍යුත් තැපෑල හෝ මුරපදය. කරුණාකර නැවත උත්සාහ කරන්න.'),
       ('ta', 'invalidCredentials', 'தவறான மின்னஞ்சல் அல்லது கடவுச்சொல். தயவுசெய்து மீண்டும் முயற்சிக்கவும்.');
INSERT INTO `localizations` (`lang`, `key`, `value`)
VALUES ('en', 'emailAlreadyExists', 'An account with this email already exists'),
       ('si', 'emailAlreadyExists', 'මෙම විද්‍යුත් තැපෑල සමඟ ගිණුමක් දැනටමත් පවතී'),
       ('ta', 'emailAlreadyExists', 'இந்த மின்னஞ்சல் மூலம் ஏற்கனவே ஒரு கணக்கு உள்ளது');
INSERT INTO `localizations` (`lang`, `key`, `value`)
VALUES ('en', 'authenticationFailed', 'Authentication failed. Please try again.'),
       ('si', 'authenticationFailed', 'සත්‍යාපනය අසාර්ථක විය. කරුණාකර නැවත උත්සාහ කරන්න.'),
       ('ta', 'authenticationFailed', 'சரிபார்ப்பு தோல்வியடைந்தது. தயவுசெய்து மீண்டும் முயற்சிக்கவும்.');


/* Signup */

INSERT INTO `localizations` (`lang`, `key`, `value`)
VALUES ('en', 'createAccount', 'Create your account'),
       ('si', 'createAccount', 'ඔබේ ගිණුම සාදන්න'),
       ('ta', 'createAccount', 'உங்கள் கணக்கை உருவாக்கவும்');
INSERT INTO `localizations` (`lang`, `key`, `value`)
VALUES ('en', 'selectRole', 'Select a role'),
       ('si', 'selectRole', 'භූමිකාවක් තෝරන්න'),
       ('ta', 'selectRole', 'ஒரு பங்கினைத் தேர்ந்தெடுக்கவும்');
INSERT INTO `localizations` (`lang`, `key`, `value`)
VALUES ('en', 'customerTitle', 'Customer'),
       ('si', 'customerTitle', 'පාරිභෝගික'),
       ('ta', 'customerTitle', 'வாடிக்கையாளர்');
INSERT INTO `localizations` (`lang`, `key`, `value`)
VALUES ('en', 'farmerTitle', 'Farmer'),
       ('si', 'farmerTitle', 'ග‌ොවියා'),
       ('ta', 'farmerTitle', 'விவசாயி');
INSERT INTO `localizations` (`lang`, `key`, `value`)
VALUES ('en', 'deliveryAgent', 'Delivery Agent'),
       ('si', 'deliveryAgent', 'බෙදාහැරීමේ නියෝජිත'),
       ('ta', 'deliveryAgent', 'விநியோக முகவர்');
INSERT INTO `localizations` (`lang`, `key`, `value`)
VALUES ('en', 'signupDesc', 'Join {{appName}} and start your journey with us'),
       ('si', 'signupDesc', '{{appName}} සමඟ ඔබේ ගමන ආරම්භ කරන්න'),
       ('ta', 'signupDesc', '{{appName}} உடன் உங்கள் பயணத்தை தொடங்கவும்');
INSERT INTO `localizations` (`lang`, `key`, `value`)
VALUES ('en', 'confirmPassword', 'Confirm Password'),
       ('si', 'confirmPassword', 'මුරපදය තහවුරු කරන්න'),
       ('ta', 'confirmPassword', 'கடவுச்சொல்லை உறுதிப்படுத்தவும்');
INSERT INTO `localizations` (`lang`, `key`, `value`)
VALUES ('en', 'firstName', 'First Name'),
       ('si', 'firstName', 'මුල් නම'),
       ('ta', 'firstName', 'முதல் பெயர்');
INSERT INTO `localizations` (`lang`, `key`, `value`)
VALUES ('en', 'lastName', 'Last Name'),
       ('si', 'lastName', 'අවසන් නම'),
       ('ta', 'lastName', 'கடைசி பெயர்');
INSERT INTO `localizations` (`lang`, `key`, `value`)
VALUES ('en', 'phone', 'Phone Number'),
       ('si', 'phone', 'දුරකථන අංකය'),
       ('ta', 'phone', 'தொலைபேசி எண்');
INSERT INTO `localizations` (`lang`, `key`, `value`)
VALUES ('en', 'phonePlaceholder', '+94 71 234 5678'),
       ('si', 'phonePlaceholder', '+94 71 234 5678'),
       ('ta', 'phonePlaceholder', '+94 71 234 5678');
INSERT INTO `localizations` (`lang`, `key`, `value`)
VALUES ('en', 'district', 'District'),
       ('si', 'district', 'දිස්ත්‍රික්කය'),
       ('ta', 'district', 'மாவட்டம்');
INSERT INTO `localizations` (`lang`, `key`, `value`)
VALUES ('en', 'selectDistrict', 'Select District'),
       ('si', 'selectDistrict', 'දිස්ත්‍රික්කය තෝරන්න'),
       ('ta', 'selectDistrict', 'மாவட்டத்தைத் தேர்ந்தெடுக்கவும்');
INSERT INTO `localizations` (`lang`, `key`, `value`)
VALUES ('en', 'address', 'Address'),
       ('si', 'address', 'ලිපිනය'),
       ('ta', 'address', 'முகவரி');
INSERT INTO `localizations` (`lang`, `key`, `value`)
VALUES ('en', 'farmDetails', 'Farm Details'),
       ('si', 'farmDetails', 'ග‌ොවිපල තොරතුරු'),
       ('ta', 'farmDetails', 'விவசாய விவரங்கள்');
INSERT INTO `localizations` (`lang`, `key`, `value`)
VALUES ('en', 'farmName', 'Farm Name'),
       ('si', 'farmName', 'ග‌ොවිපලහි නම'),
       ('ta', 'farmName', 'விவசாய பெயர்');
INSERT INTO `localizations` (`lang`, `key`, `value`)
VALUES ('en', 'farmNamePlaceholder', 'Farm Name');
INSERT INTO `localizations` (`lang`, `key`, `value`)
VALUES ('en', 'bankDetails', 'Bank Details'),
       ('si', 'bankDetails', 'බැංකු තොරතුරු'),
       ('ta', 'bankDetails', 'வங்கி விவரங்கள்');
INSERT INTO `localizations` (`lang`, `key`, `value`)
VALUES ('en', 'bankName', 'Bank Name'),
       ('si', 'bankName', 'බැංකු නම'),
       ('ta', 'bankName', 'வங்கி பெயர்');
INSERT INTO `localizations` (`lang`, `key`, `value`)
VALUES ('en', 'bankAccountNumber', 'Bank Account Number'),
       ('si', 'bankAccountNumber', 'බැංකු ගිණුම් අංකය'),
       ('ta', 'bankAccountNumber', 'வங்கி கணக்கு எண்');
INSERT INTO `localizations` (`lang`, `key`, `value`)
VALUES ('en', 'signup', 'Sign Up'),
       ('si', 'signup', 'ලියාපදිංචි වන්න'),
       ('ta', 'signup', 'பதிவு செய்யவும்');
INSERT INTO `localizations` (`lang`, `key`, `value`)
VALUES ('en', 'alreadyHaveAccount', 'Already have an account?'),
       ('si', 'alreadyHaveAccount', 'ගිණුමක් තිබේද?'),
       ('ta', 'alreadyHaveAccount', 'ஏற்கனவே கணக்கு உள்ளதா?');
INSERT INTO `localizations` (`lang`, `key`, `value`)
VALUES ('en', 'emailRequired', 'Email is required'),
       ('si', 'emailRequired', 'විද්‍යුත් තැපෑල අවශ්‍යයි'),
       ('ta', 'emailRequired', 'மின்னஞ்சல் தேவை');
INSERT INTO `localizations` (`lang`, `key`, `value`)
VALUES ('en', 'emailInvalid', 'Please enter a valid email'),
       ('si', 'emailInvalid', 'කරුණාකර වලංගු විද්‍යුත් තැපෑලක් ඇතුළත් කරන්න'),
       ('ta', 'emailInvalid', 'சரியான மின்னஞ்சலை உள்ளிடவும்');
INSERT INTO `localizations` (`lang`, `key`, `value`)
VALUES ('en', 'passwordRequired', 'Password is required'),
       ('si', 'passwordRequired', 'මුරපදය අවශ්‍යයි'),
       ('ta', 'passwordRequired', 'கடவுச்சொல் தேவை');
INSERT INTO `localizations` (`lang`, `key`, `value`)
VALUES ('en', 'passwordTooShort', 'Password must be at least 8 characters'),
       ('si', 'passwordTooShort', 'මුරපදය අවම වශයෙන් අක්ෂර 8 ක් දිග විය යුතුය'),
       ('ta', 'passwordTooShort', 'கடவுச்சொல் குறைந்தது 8 எழுத்துகள் நீளமாக இருக்க வேண்டும்');
INSERT INTO `localizations` (`lang`, `key`, `value`)
VALUES ('en', 'passwordMismatch', 'Passwords do not match'),
       ('si', 'passwordMismatch', 'මුරපද නොගැලපේ'),
       ('ta', 'passwordMismatch', 'கடவுச்சொற்கள் பொருந்தவில்லை');
INSERT INTO `localizations` (`lang`, `key`, `value`)
VALUES ('en', 'firstNameRequired', 'First name is required'),
       ('si', 'firstNameRequired', 'මුල් නම අවශ්‍යයි'),
       ('ta', 'firstNameRequired', 'முதல் பெயர் தேவை');
INSERT INTO `localizations` (`lang`, `key`, `value`)
VALUES ('en', 'lastNameRequired', 'Last name is required'),
       ('si', 'lastNameRequired', 'අවසන් නම අවශ්‍යයි'),
       ('ta', 'lastNameRequired', 'கடைசி பெயர் தேவை');
INSERT INTO `localizations` (`lang`, `key`, `value`)
VALUES ('en', 'phoneRequired', 'Phone number is required'),
       ('si', 'phoneRequired', 'දුරකථන අංකය අවශ්‍යයි'),
       ('ta', 'phoneRequired', 'தொலைபேசி எண் தேவை');
INSERT INTO `localizations` (`lang`, `key`, `value`)
VALUES ('en', 'roleRequired', 'Please select a role'),
       ('si', 'roleRequired', 'කරුණාකර භූමිකාවක් තෝරන්න'),
       ('ta', 'roleRequired', 'ஒரு பங்கினைத் தேர்ந்தெடுக்கவும்');
INSERT INTO `localizations` (`lang`, `key`, `value`)
VALUES ('en', 'confirmPasswordRequired', 'Please confirm your password'),
       ('si', 'confirmPasswordRequired', 'කරුණාකර ඔබේ මුරපදය තහවුරු කරන්න'),
       ('ta', 'confirmPasswordRequired', 'உங்கள் கடவுச்சொல்லை உறுதிப்படுத்தவும்');
INSERT INTO `localizations` (`lang`, `key`, `value`)
VALUES ('en', 'termsText',
        'By proceeding, you agree to our <termsLink>Terms of Service</termsLink> and <privacyLink>Privacy Policy</privacyLink>'),
       ('si', 'termsText',
        'ඉදිරියට යාමෙන්, ඔබ අපගේ <termsLink>සේවා කොන්දේසි</termsLink> සහ <privacyLink>පෞද්ගලිකත්ව ප්‍රතිපත්තිය</privacyLink> පිළිගනී'),
       ('ta', 'termsText',
        'தொடர்வதன் மூலம், நீங்கள் எங்கள் <termsLink>சேவை விதிமுறைகள்</termsLink> மற்றும் <privacyLink>தனியுரிமை கொள்கை</privacyLink> உடன்படுகிறீர்கள்');

/* Logout */
INSERT INTO `localizations` (`lang`, `key`, `value`)
VALUES ('en', 'logout', 'Logout'),
       ('si', 'logout', 'ඉවත්වීම'),
       ('ta', 'logout', 'வெளியேறு');
INSERT INTO `localizations` (`lang`, `key`, `value`)
VALUES ('en', 'logoutRedirect', 'You will be redirected to the login page.'),
       ('si', 'logoutRedirect', 'ඔබ පිවිසුම් පිටුවට යොමු වීමට යොමු විය හැක.'),
       ('ta', 'logoutRedirect', 'நீங்கள் உள்நுழைவு பக்கத்திற்கு மறுஇயக்கப்படுவீர்கள்.');
INSERT INTO `localizations` (`lang`, `key`, `value`)
VALUES ('en', 'logoutConfirmation', 'Are you sure you want to logout?'),
       ('si', 'logoutConfirmation', 'ඔබට ඉවත්වීමට අවශ්‍යද?'),
       ('ta', 'logoutConfirmation', 'நீங்கள் வெளியேற விரும்புகிறீர்களா?');


/* ============================= */
/* Profile Page Locales          */
/* ============================= */
INSERT INTO `localizations` (`lang`, `key`, `value`)
VALUES ('en', 'profile', 'Profile'),
       ('si', 'profile', 'පැතිකඩ'),
       ('ta', 'profile', 'சுயவிவரம்');
INSERT INTO `localizations` (`lang`, `key`, `value`)
VALUES ('en', 'manageYourAccountSettings', 'Manage Your Account Settings'),
       ('si', 'manageYourAccountSettings', 'ඔබේ ගිණුම් සැකසුම් කළමනාකරණය කරන්න'),
       ('ta', 'manageYourAccountSettings', 'உங்கள் கணக்கு அமைப்புகளை நிர்வகிக்கவும்');
INSERT INTO `localizations` (`lang`, `key`, `value`)
VALUES ('en', 'personalInfo', 'Personal Information'),
       ('si', 'personalInfo', 'පෞද්ගලික තොරතුරු'),
       ('ta', 'personalInfo', 'தனிப்பட்ட தகவல்');
INSERT INTO `localizations` (`lang`, `key`, `value`)
VALUES ('en', 'security', 'Security'),
       ('si', 'security', 'ආරක්ෂාව'),
       ('ta', 'security', 'பாதுகாப்பு');
INSERT INTO `localizations` (`lang`, `key`, `value`)
VALUES ('en', 'dangerZone', 'Danger Zone'),
       ('si', 'dangerZone', 'අවදානම් කලාපය'),
       ('ta', 'dangerZone', 'ஆபத்து மண்டலம்');

INSERT INTO `localizations` (`lang`, `key`, `value`)
VALUES ('en', 'personalInformation', 'Personal Information'),
       ('si', 'personalInformation', 'පෞද්ගලික තොරතුරු'),
       ('ta', 'personalInformation', 'தனிப்பட்ட தகவல்');
INSERT INTO `localizations` (`lang`, `key`, `value`)
VALUES ('en', 'updateYourPersonalDetails', 'Update Your Personal Details'),
       ('si', 'updateYourPersonalDetails', 'ඔබේ පෞද්ගලික විස්තර යාවත්කාලීන කරන්න'),
       ('ta', 'updateYourPersonalDetails', 'உங்கள் தனிப்பட்ட விவரங்களை புதுப்பிக்கவும்');
INSERT INTO `localizations` (`lang`, `key`, `value`)
VALUES ('en', 'basicInformation', 'Basic Information'),
       ('si', 'basicInformation', 'මූලික තොරතුරු'),
       ('ta', 'basicInformation', 'அடிப்படை தகவல்');

INSERT INTO `localizations` (`lang`, `key`, `value`)
VALUES ('en', 'contactInformation', 'Contact Information'),
       ('si', 'contactInformation', 'සම්බන්ධතා තොරතුරු'),
       ('ta', 'contactInformation', 'தொடர்பு தகவல்');
INSERT INTO `localizations` (`lang`, `key`, `value`)
VALUES ('en', 'emailCannotBeChanged', 'Email cannot be changed'),
       ('si', 'emailCannotBeChanged', 'විද්‍යුත් තැපෑල වෙනස් කළ නොහැක'),
       ('ta', 'emailCannotBeChanged', 'மின்னஞ்சலை மாற்ற முடியாது');
INSERT INTO `localizations` (`lang`, `key`, `value`)
VALUES ('en', 'addressInformation', 'Address Information'),
       ('si', 'addressInformation', 'ලිපිනය තොරතුරු'),
       ('ta', 'addressInformation', 'முகவரி தகவல்');

INSERT INTO `localizations` (`lang`, `key`, `value`)
VALUES ('en', 'changePassword', 'Change Password'),
       ('si', 'changePassword', 'මුරපදය වෙනස් කරන්න'),
       ('ta', 'changePassword', 'கடவுச்சொல்லை மாற்றவும்');
INSERT INTO `localizations` (`lang`, `key`, `value`)
VALUES ('en', 'currentPassword', 'Current Password'),
       ('si', 'currentPassword', 'වත්මන් මුරපදය'),
       ('ta', 'currentPassword', 'தற்போதைய கடவுச்சொல்');
INSERT INTO `localizations` (`lang`, `key`, `value`)
VALUES ('en', 'newPassword', 'New Password'),
       ('si', 'newPassword', 'නව මුරපදය'),
       ('ta', 'newPassword', 'புதிய கடவுச்சொல்');
INSERT INTO `localizations` (`lang`, `key`, `value`)
VALUES ('en', 'updateYourPasswordToKeepAccountSecure', 'Update Your Password to Keep Your Account Secure'),
       ('si', 'updateYourPasswordToKeepAccountSecure', 'ඔබේ ගිණුම ආරක්ෂිතව තබා ගැනීමට ඔබේ මුරපදය යාවත්කාලීන කරන්න'),
       ('ta', 'updateYourPasswordToKeepAccountSecure',
        'உங்கள் கணக்கை பாதுகாப்பாக வைக்க உங்கள் கடவுச்சொல்லை புதுப்பிக்கவும்');
INSERT INTO `localizations` (`lang`, `key`, `value`)
VALUES ('en', 'confirmNewPassword', 'Confirm New Password'),
       ('si', 'confirmNewPassword', 'නව මුරපදය තහවුරු කරන්න'),
       ('ta', 'confirmNewPassword', 'புதிய கடவுச்சொல்லை உறுதிப்படுத்தவும்');
INSERT INTO `localizations` (`lang`, `key`, `value`)
VALUES ('en', 'passwordMustBeAtLeast8Characters', 'Password must be at least 8 characters long'),
       ('si', 'passwordMustBeAtLeast8Characters', 'මුරපදය අවම වශයෙන් අක්ෂර 8 ක් දිග විය යුතුය'),
       ('ta', 'passwordMustBeAtLeast8Characters', 'கடவுச்சொல் குறைந்தது 8 எழுத்துகள் நீளமாக இருக்க வேண்டும்');

INSERT INTO `localizations` (`lang`, `key`, `value`)
VALUES ('en', 'irreversibleActions', 'These actions are irreversible'),
       ('si', 'irreversibleActions', 'මෙම ක්‍රියා මාරු කළ නොහැක'),
       ('ta', 'irreversibleActions', 'இந்த நடவடிக்கைகள் மாற்ற முடியாது');
INSERT INTO `localizations` (`lang`, `key`, `value`)
VALUES ('en', 'deleteAccount', 'Delete Account'),
       ('si', 'deleteAccount', 'ගිණුම මකන්න'),
       ('ta', 'deleteAccount', 'கணக்கை நீக்கு');
INSERT INTO `localizations` (`lang`, `key`, `value`)
VALUES ('en', 'deleteAccountWarning',
        'Deleting your account will permanently remove all your data and cannot be undone. Please proceed with caution.'),
       ('si', 'deleteAccountWarning',
        'ඔබේ ගිණුම මකීමෙන් ඔබේ සියලුම දත්ත ස්ථිරවම ඉවත් කරනු ලැබේ. කරුණාකර අවධානයෙන් ඉදිරියට යන්න.'),
       ('ta', 'deleteAccountWarning',
        'உங்கள் கணக்கை நீக்குவது உங்கள் அனைத்து தரவுகளையும் நிரந்தரமாக நீக்கும் மற்றும் அதை மாற்ற முடியாது. தயவுசெய்து கவனமாக தொடரவும்.');
INSERT INTO `localizations` (`lang`, `key`, `value`)
VALUES ('en', 'deleteMyAccount', 'Delete My Account'),
       ('si', 'deleteMyAccount', 'මගේ ගිණුම මකන්න'),
       ('ta', 'deleteMyAccount', 'என் கணக்கை நீக்கு');
INSERT INTO `localizations` (`lang`, `key`, `value`)
VALUES ('en', 'quickLogout', 'Quick Logout'),
       ('si', 'quickLogout', 'ඉක්මන් ඉවත්වීම'),
       ('ta', 'quickLogout', 'விரைவு வெளியேறு');
INSERT INTO `localizations` (`lang`, `key`, `value`)
VALUES ('en', 'logoutFromAllDevices', 'Logout from All Devices'),
       ('si', 'logoutFromAllDevices', 'සියලුම උපාංග වලින් ඉවත්වන්න'),
       ('ta', 'logoutFromAllDevices', 'அனைத்து சாதனங்களிலிருந்தும் வெளியேறு');


/* ============================= */
/* Search/Browse Products        */
/* ============================= */
INSERT INTO `localizations` (`lang`, `key`, `value`)
VALUES ('en', 'featuredProducts', 'Featured Products'),
       ('si', 'featuredProducts', 'විශේෂිත නිෂ්පාදන'),
       ('ta', 'featuredProducts', 'சிறப்பு தயாரிப்புகள்');
INSERT INTO `localizations` (`lang`, `key`, `value`)
VALUES ('en', 'featuredProductsDesc', 'Discover our featured products'),
       ('si', 'featuredProductsDesc', 'අපගේ විශේෂිත නිෂ්පාදන සොයා ගන්න'),
       ('ta', 'featuredProductsDesc', 'எங்கள் சிறப்பு தயாரிப்புகளை கண்டறியவும்');
INSERT INTO `localizations` (`lang`, `key`, `value`)
VALUES ('en', 'heroTitle', 'Fresh Produce Market'),
       ('si', 'heroTitle', 'නවීන නිෂ්පාදන වෙළඳපොළ'),
       ('ta', 'heroTitle', 'புதிய உற்பத்தி சந்தை');
INSERT INTO `localizations` (`lang`, `key`, `value`)
VALUES ('en', 'heroSubtitle', 'Discover the freshest fruits, vegetables, and farm products directly from local farmers'),
       ('si', 'heroSubtitle', 'නවීන නිෂ්පාදන, එළවළු, සහ ගොවියාගේ නිෂ්පාදන සොයා ගන්න'),
       ('ta', 'heroSubtitle', 'புதிய எலுமிச்சை, காய்கறிகள் மற்றும் விவசாயி தயாரிப்புகளை கண்டறியவும்');
INSERT INTO `localizations` (`lang`, `key`, `value`)
VALUES ('en', 'browseAllProducts', 'Browse All Products'),
       ('si', 'browseAllProducts', 'සියලුම නිෂ්පාදන සොයා බලන්න'),
       ('ta', 'browseAllProducts', 'அனைத்து தயாரிப்புகளையும் உலாவவும்');
INSERT INTO `localizations` (`lang`, `key`, `value`)
VALUES ('en', 'shopByCategory', 'Shop By Category'),
       ('si', 'shopByCategory', 'ප්‍රවර්ගය අනුව මිලදී ගන්න'),
       ('ta', 'shopByCategory', 'வகைப்படி வாங்குங்கள்');
INSERT INTO `localizations` (`lang`, `key`, `value`)
VALUES ('en', 'vegetables', 'Vegetables'),
       ('si', 'vegetables', 'එළවළු'),
       ('ta', 'vegetables', 'காய்கறிகள்');
INSERT INTO `localizations` (`lang`, `key`, `value`)
VALUES ('en', 'fruits', 'Fruits'),
       ('si', 'fruits', 'පළතුරු'),
       ('ta', 'fruits', 'பழங்கள்');
INSERT INTO `localizations` (`lang`, `key`, `value`)
VALUES ('en', 'grains', 'Grains'),
       ('si', 'grains', 'ධාන්‍යමය ආහාර'),
       ('ta', 'grains', 'அரிசி');
INSERT INTO `localizations` (`lang`, `key`, `value`)
VALUES ('en', 'dairy', 'Dairy'),
       ('si', 'dairy', 'කිරි ආශ්‍රිත නිෂ්පාදන'),
       ('ta', 'dairy', 'பால்');
INSERT INTO `localizations` (`lang`, `key`, `value`)
VALUES ('en', 'noProductsFound', 'No Products Found'),
       ('si', 'noProductsFound', 'නිෂ්පාදන කිසිවක් හමු නොවීය'),
       ('ta', 'noProductsFound', 'பொருட்கள் எதுவும் காணப்படவில்லை');
INSERT INTO `localizations` (`lang`, `key`, `value`)
VALUES ('en', 'clearFilters', 'Clear Filters'),
       ('si', 'clearFilters', 'පෙරහන ඉවත් කරන්න'),
       ('ta', 'clearFilters', 'வடிகட்டிகளை நீக்கு');
INSERT INTO `localizations` (`lang`, `key`, `value`)
VALUES ('en', 'searchProducts', 'Search Products'),
       ('si', 'searchProducts', 'නිෂ්පාදන සොයන්න'),
       ('ta', 'searchProducts', 'பொருட்களைத் தேடு');
INSERT INTO `localizations` (`lang`, `key`, `value`)
VALUES ('en', 'cart', 'Cart'),
       ('si', 'cart', 'කරත්තය'),
       ('ta', 'cart', 'கார்ட்டு');
INSERT INTO `localizations` (`lang`, `key`, `value`)
VALUES ('en', 'addToCart', 'Add To Cart'),
       ('si', 'addToCart', 'කරත්තයට එක් කරන්න'),
       ('ta', 'addToCart', 'கார்ட்டில் சேர்க்கவும்');
INSERT INTO `localizations` (`lang`, `key`, `value`)
VALUES ('en', 'loginRequired', 'Login Required'),
       ('si', 'loginRequired', 'ලොග් වීම අවශ්‍යයි'),
       ('ta', 'loginRequired', 'உள்நுழைவது தேவை');
INSERT INTO `localizations` (`lang`, `key`, `value`)
VALUES ('en', 'loginRequiredToAddToCart', 'Login Required to Add to Cart'),
       ('si', 'loginRequiredToAddToCart', 'කරත්තයට එක් කිරීමට ලොග් වීම අවශ්‍යයි'),
       ('ta', 'loginRequiredToAddToCart', 'கார்ட்டில் சேர்க்குவதற்கு உள்நுழைவது தேவை');
INSERT INTO `localizations` (`lang`, `key`, `value`)
VALUES ('en', 'loginRequiredToAccessCart', 'Login Required to Access Cart'),
       ('si', 'loginRequiredToAccessCart', 'කරත්තයට ප්‍රවේශ වීමට ලොග් වීම අවශ්‍යයි'),
       ('ta', 'loginRequiredToAccessCart', 'கார்ட்டிற்கு அணுகுவதற்கு உள்நுழைவது தேவை');
INSERT INTO `localizations` (`lang`, `key`, `value`)
VALUES ('en', 'clearCart', 'Clear Cart'),
       ('si', 'clearCart', 'කරත්තය හිස් කරන්න'),
       ('ta', 'clearCart', 'கார்ட்டை நீக்கு');
INSERT INTO `localizations` (`lang`, `key`, `value`)
VALUES ('en', 'emptyCart', 'Your cart is empty'),
       ('si', 'emptyCart', 'ඔබේ කරත්තය හිස් වේ'),
       ('ta', 'emptyCart', 'உங்கள் கார்ட்டு காலியாக உள்ளது');
INSERT INTO `localizations` (`lang`, `key`, `value`)
VALUES ('en', 'emptyCartDescription', 'Please add some products to your cart.'),
       ('si', 'emptyCartDescription', 'කරුණාකර ඔබේ කරත්තයට අයිතම එක් කරන්න.'),
       ('ta', 'emptyCartDescription', 'தயவுசெய்து உங்கள் கார்ட்டுக்கு சில பொருட்களைச் சேர்க்கவும்.');
INSERT INTO `localizations` (`lang`, `key`, `value`)
VALUES ('en', 'continueShopping', 'Continue Shopping'),
        ('si', 'continueShopping', 'ඉදිරියට මිලදී ගැනීම'),
        ('ta', 'continueShopping', 'தொடர்ந்து வாங்குங்கள்');
INSERT INTO `localizations` (`lang`, `key`, `value`)
VALUES ('en', 'placeOrder', 'Place Order'),
       ('si', 'placeOrder', 'ඇණවුම තබන්න'),
       ('ta', 'placeOrder', 'ஆர்டரை வைக்கவும்');
INSERT INTO `localizations` (`lang`, `key`, `value`)
VALUES ('en', 'cartItems', 'Cart Items'),
       ('si', 'cartItems', 'කරත්ත අයිතම'),
       ('ta', 'cartItems', 'கார்ட்டு உருப்படிகள்');
INSERT INTO `localizations` (`lang`, `key`, `value`)
VALUES ('en', 'cartItemCount', '{{count}} item(s) in cart'),
       ('si', 'cartItemCount', 'අයිතම {{count}}ක් කරත්තයේ ඇත'),
       ('ta', 'cartItemCount', '{{count}} பொருள் கார்ட்டில் உள்ளன');
INSERT INTO `localizations` (`lang`, `key`, `value`)
VALUES ('en', 'orderSummary', 'Order Summary'),
       ('si', 'orderSummary', 'ඇණවුම් සාරාංශය'),
       ('ta', 'orderSummary', 'ஆர்டர் சுருக்கம்');
INSERT INTO `localizations` (`lang`, `key`, `value`)
VALUES ('en', 'subtotal', 'Subtotal'),
       ('si', 'subtotal', 'අනුමුදල'),
       ('ta', 'subtotal', 'மொத்தம்');
INSERT INTO `localizations` (`lang`, `key`, `value`)
VALUES ('en', 'total', 'Total'),
       ('si', 'total', 'මුළු මුදල'),
       ('ta', 'total', 'மொத்தம்');
INSERT INTO `localizations` (`lang`, `key`, `value`)
VALUES ('en', 'tax', 'Tax'),
       ('si', 'tax', 'බදු'),
       ('ta', 'tax', 'வரி');
INSERT INTO `localizations` (`lang`, `key`, `value`)
VALUES ('en', 'shipping', 'Shipping'),
       ('si', 'shipping', 'බෙදාහැරීම්'),
       ('ta', 'shipping', 'கப்பல்');
INSERT INTO `localizations` (`lang`, `key`, `value`)
VALUES ('en', 'freeShipping', 'Free Shipping'),
       ('si', 'freeShipping', 'බෙදාහැරීම නොමිලේ'),
       ('ta', 'freeShipping', 'இலவச கப்பல்');
INSERT INTO `localizations` (`lang`, `key`, `value`)
VALUES ('en', 'proceedToCheckout', 'Proceed to Checkout'),
       ('si', 'proceedToCheckout', 'පරීක්ෂා කිරීමට යන්න'),
       ('ta', 'proceedToCheckout', 'செலுத்துவதற்கு செல்லவும்');
INSERT INTO `localizations` (`lang`, `key`, `value`)
VALUES ('en', 'checkout', 'Checkout'),
       ('si', 'checkout', 'පරීක්ෂා කිරීම'),
       ('ta', 'checkout', 'செலுத்துதல்');
INSERT INTO `localizations` (`lang`, `key`, `value`)
VALUES ('en', 'secureCheckout', 'Secure Checkout'),
       ('si', 'secureCheckout', 'ආරක්ෂිත පරීක්ෂා කිරීම'),
       ('ta', 'secureCheckout', 'பாதுகாப்பான செலுத்துதல்');
INSERT INTO `localizations` (`lang`, `key`, `value`)
VALUES ('en', 'returnPolicy', 'Return Policy'),
       ('si', 'returnPolicy', 'ආපසු යැවීමේ ප්‍රතිපත්තිය'),
       ('ta', 'returnPolicy', 'திரும்பும் கொள்கை');
INSERT INTO `localizations` (`lang`, `key`, `value`)
VALUES ('en', 'noAddressOnProfile', 'No address found on profile'),
       ('si', 'noAddressOnProfile', 'ගිණුමේ ලිපිනයක් හමු නොවීය'),
       ('ta', 'noAddressOnProfile', 'பொதுவாக உள்ள முகவரி இல்லை');

/* ============================= */
/* Farmer -> My Products         */
/* ============================= */
INSERT INTO `localizations` (`lang`, `key`, `value`)
VALUES ('en', 'myProducts', 'My Products'),
       ('si', 'myProducts', 'මගේ නිෂ්පාදන'),
       ('ta', 'myProducts', 'என் தயாரிப்புகள்');
INSERT INTO `localizations` (`lang`, `key`, `value`)
VALUES ('en', 'manageAndViewYourFarmProducts', 'Manage and View Your Farm Products'),
       ('si', 'manageAndViewYourFarmProducts', 'ඔබේ කෘෂිකර්ම නිෂ්පාදන කළමනාකරණය සහ දර්ශනය'),
       ('ta', 'manageAndViewYourFarmProducts', 'உங்கள் விவசாய தயாரிப்புகளை நிர்வகிக்கவும் மற்றும் காண்க');
INSERT INTO `localizations` (`lang`, `key`, `value`)
VALUES ('en', 'addNewProduct', 'Add New Product'),
       ('si', 'addNewProduct', 'නව නිෂ්පාදනයක් එක් කරන්න'),
       ('ta', 'addNewProduct', 'புதிய தயாரிப்பைச் சேர்க்கவும்');
INSERT INTO `localizations` (`lang`, `key`, `value`)
VALUES ('en', 'totalProducts', 'Total Products'),
       ('si', 'totalProducts', 'මුළු නිෂ්පාදන'),
       ('ta', 'totalProducts', 'மொத்த தயாரிப்புகள்');
INSERT INTO `localizations` (`lang`, `key`, `value`)
VALUES ('en', 'activeProducts', 'Active Products'),
       ('si', 'activeProducts', 'ක්‍රියාකාරී නිෂ්පාදන'),
       ('ta', 'activeProducts', 'செயல்பாட்டில் உள்ள தயாரிப்புகள்');
INSERT INTO `localizations` (`lang`, `key`, `value`)
VALUES ('en', 'totalInventory', 'Total Inventory'),
       ('si', 'totalInventory', 'මුළු ගබඩා'),
       ('ta', 'totalInventory', 'மொத்த கையிருப்பு');


/* ============================= */
/* Order History Page Locales     */
/* ============================= */

INSERT INTO `localizations` (`lang`, `key`, `value`) VALUES
        ('en', 'orderHistory', 'Order History'),
        ('si', 'orderHistory', 'ඇණවුම් ඉතිහාසය'),
        ('ta', 'orderHistory', 'ஆர்டர் வரலாறு'),
        ('en', 'manageAndViewYourOrders', 'Manage and View Your Orders'),
        ('si', 'manageAndViewYourOrders', 'ඔබේ ඇණවුම් කළමනාකරණය සහ දර්ශනය'),
        ('ta', 'manageAndViewYourOrders', 'உங்கள் ஆர்டர்களை நிர்வகிக்கவும் மற்றும் காண்க'),
        ('en', 'noOrdersFound', 'No orders found.'),
        ('si', 'noOrdersFound', 'ඇණවුම් කිසිවක් හමු නොවීය.'),
        ('ta', 'noOrdersFound', 'ஆர்டர்கள் எதுவும் காணப்படவில்லை.'),
        ('en', 'ordersAppearHere', 'Your orders will appear here once placed.'),
        ('si', 'ordersAppearHere', 'ඔබේ ඇණවුම් මෙහි පෙන්වනු ලැබේ.'),
        ('ta', 'ordersAppearHere', 'உங்கள் ஆர்டர்கள் இங்கே தோன்றும்.'),
        ('en', 'order', 'Order'),
        ('si', 'order', 'ඇණවුම'),
        ('ta', 'order', 'ஆர்டர்'),
        ('en', 'showDetails', 'Show Details'),
        ('si', 'showDetails', 'විස්තර පෙන්වන්න'),
        ('ta', 'showDetails', 'விவரங்களை காட்டு'),
        ('en', 'hideDetails', 'Hide Details'),
        ('si', 'hideDetails', 'විස්තර සඟවන්න'),
        ('ta', 'hideDetails', 'விவரங்களை மறைக்கவும்'),
        ('en', 'items', 'Items'),
        ('si', 'items', 'අයිතම'),
        ('ta', 'items', 'உள்ளடக்கம்'),
        ('en', 'placedAt', 'Placed At'),
        ('si', 'placedAt', 'ඇතුළත් කරන ලදී'),
        ('ta', 'placedAt', 'நிறுத்தப்பட்டது'),
        ('en', 'deliveryAddress', 'Delivery Address'),
        ('si', 'deliveryAddress', 'බෙදාහැරීමේ ලිපිනය'),
        ('ta', 'deliveryAddress', 'விநியோக முகவரி'),
        ('en', 'deliveryInformation', 'Delivery Information'),
        ('si', 'deliveryInformation', 'බෙදාහැරීමේ තොරතුරු'),
        ('ta', 'deliveryInformation', 'விநியோக தகவல்'),
        ('en', 'orderTimeline', 'Order Timeline'),
        ('si', 'orderTimeline', 'ඇණවුම් කාලරේඛාව'),
        ('ta', 'orderTimeline', 'ஆர்டர் காலவரிசை'),
        ('en', 'orderItems', 'Order Items'),
        ('si', 'orderItems', 'ඇණවුම් අයිතම'),
        ('ta', 'orderItems', 'ஆர்டர் பொருட்கள்'),
        ('en', 'customerInformation', 'Customer Information'),
        ('si', 'customerInformation', 'පාරිභෝගික තොරතුරු'),
        ('ta', 'customerInformation', 'வாடிக்கையாளர் தகவல்'),
        ('en', 'orderNumber', 'Order Number'),
        ('si', 'orderNumber', 'ඇණවුම් අංකය'),
        ('ta', 'orderNumber', 'ஆர்டர் எண்'),
        ('en', 'orderDate', 'Order Date'),
        ('si', 'orderDate', 'ඇණවුම් දිනය'),
        ('ta', 'orderDate', 'ஆர்டர் தேதி'),
        ('en', 'status', 'Status'),
        ('si', 'status', 'තත්ත්වය'),
        ('ta', 'status', 'நிலை'),
        ('en', 'backToOrders', 'Back to Orders'),
        ('si', 'backToOrders', 'ඇණවුම් වෙත ආපසු'),
        ('ta', 'backToOrders', 'ஆர்டர்களுக்கு திரும்பு'),
        ('en', 'orderPlacedOn', 'Order placed on'),
        ('si', 'orderPlacedOn', 'ඇණවුම ඇතුළත් කරන ලදී'),
        ('ta', 'orderPlacedOn', 'ஆர்டர் வைக்கப்பட்டது');

INSERT INTO `localizations` (`lang`, `key`, `value`) VALUES
('en', 'trackAndManageOrders', 'Track and Manage Your Orders'),
('si', 'trackAndManageOrders', 'ඔබේ ඇණවුම් අනුගමනය සහ කළමනාකරණය කරන්න'),
('ta', 'trackAndManageOrders', 'உங்கள் ஆர்டர்களை கண்காணிக்கவும் மற்றும் நிர்வகிக்கவும்');

INSERT INTO `localizations` (`lang`, `key`, `value`)
VALUES ('en', 'viewOrderDetails', 'View Order Details'),
        ('si', 'viewOrderDetails', 'ඇණවුම් විස්තර බලන්න'),
        ('ta', 'viewOrderDetails', 'ஆர்டர் விவரங்களைப் பார்க்கவும்');

INSERT INTO `localizations` (`lang`, `key`, `value`)
VALUES ('en', 'deliveryDetails', 'Delivery Details'),
        ('si', 'deliveryDetails', 'බෙදාහැරීමේ විස්තර'),
        ('ta', 'deliveryDetails', 'விநியோக விவரங்கள்');

INSERT INTO `localizations` (`lang`, `key`, `value`)
VALUES ('en', 'payment', 'Payment'),
       ('si', 'payment', 'ගෙවීම'),
       ('ta', 'payment', 'கட்டணம்');

INSERT INTO `localizations` (`lang`, `key`, `value`)
VALUES ('en', 'paymentDetails', 'Payment Details'),
       ('si', 'paymentDetails', 'ගෙවීම් විස්තර'),
       ('ta', 'paymentDetails', 'கட்டண விவரங்கள்');

INSERT INTO `localizations` (`lang`, `key`, `value`)
VALUES ('en', 'billingAddress', 'Billing Address'),
       ('si', 'billingAddress', 'බිල්පත් ලිපිනය'),
       ('ta', 'billingAddress', 'பில்லிங் முகவரி');

INSERT INTO `localizations` (`lang`, `key`, `value`)
VALUES ('en', 'totalAmount', 'Total Amount'),
       ('si', 'totalAmount', 'මුළු මුදල'),
       ('ta', 'totalAmount', 'மொத்த தொகை');

INSERT INTO `localizations` (`lang`, `key`, `value`)
VALUES ('en', 'paymentSecurityNotice', 'Your payment information is securely processed.'),
       ('si', 'paymentSecurityNotice', 'ඔබේ ගෙවීම් තොරතුරු ආරක්ෂිතව සැකසෙයි.'),
       ('ta', 'paymentSecurityNotice', 'உங்கள் கட்டண தகவல் பாதுகாப்பாக செயலாக்கப்படுகிறது.');

INSERT INTO `localizations` (`lang`, `key`, `value`)
VALUES ('en', 'payNow', 'Pay Now'),
       ('si', 'payNow', 'දැන් ගෙවන්න'),
       ('ta', 'payNow', 'இப்போது பணம் செலுத்தவும்');

INSERT INTO `localizations` (`lang`, `key`, `value`)
VALUES ('en', 'deliveryFee', 'Delivery Fee'),
       ('si', 'deliveryFee', 'බෙදාහැරීමේ ගාස්තුව'),
       ('ta', 'deliveryFee', 'விநியோக கட்டணம்');

INSERT INTO `localizations` (`lang`, `key`, `value`)
VALUES ('en', 'reviewAndPay', 'Review and Pay'),
       ('si', 'reviewAndPay', 'සමාලෝචනය සහ ගෙවීම'),
       ('ta', 'reviewAndPay', 'சரிபார்த்து பணம் செலுத்தவும்');

INSERT INTO `localizations` (`lang`, `key`, `value`)
VALUES ('en', 'supportAvailable', 'Support Available'),
       ('si', 'supportAvailable', 'සහාය ලබා ගත හැක'),
       ('ta', 'supportAvailable', 'ஆதரவு கிடைக்கிறது');



/* ============================= */
/* Reviews Page Locales         */
/* ============================= */

INSERT INTO `localizations` (`lang`, `key`, `value`)
VALUES ('en', 'product.reviews', 'Product Reviews'),
       ('si', 'product.reviews', 'නිෂ්පාදන සමාලෝචන'),
       ('ta', 'product.reviews', 'தயாரிப்பு மதிப்பீடுகள்');
INSERT INTO `localizations` (`lang`, `key`, `value`)
VALUES ('en', 'product.available', 'Product Availability'),
       ('si', 'product.available', 'නිෂ්පාදන ලබාගැනීම'),
       ('ta', 'product.available', 'தயாரிப்பு கிடைக்கும்');
INSERT INTO `localizations` (`lang`, `key`, `value`)
VALUES ('en', 'product.unit', 'Product Unit'),
       ('si', 'product.unit', 'නිෂ්පාදන ඒකකය'),
       ('ta', 'product.unit', 'தயாரிப்பு அலகு');
INSERT INTO `localizations` (`lang`, `key`, `value`)
VALUES ('en', 'product.noReviews', 'No reviews yet.'),
       ('si', 'product.noReviews', 'අදාල සමාලෝචන කිසිවක් නැත.'),
       ('ta', 'product.noReviews', 'மதிப்பீடுகள் எதுவும் இல்லை.');

INSERT INTO `localizations` (`lang`, `key`, `value`)
VALUES ('en', 'image', 'Image'),
       ('si', 'image', 'පින්තූරය'),
       ('ta', 'image', 'படம்');
INSERT INTO `localizations` (`lang`, `key`, `value`)
VALUES ('en', 'productName', 'Product Name'),
       ('si', 'productName', 'නිෂ්පාදන නම'),
       ('ta', 'productName', 'தயாரிப்பு பெயர்');
INSERT INTO `localizations` (`lang`, `key`, `value`)
VALUES ('en', 'price', 'Price'),
       ('si', 'price', 'මිල'),
       ('ta', 'price', 'விலை');
INSERT INTO `localizations` (`lang`, `key`, `value`)
VALUES ('en', 'inventory', 'Inventory'),
       ('si', 'inventory', 'ගබඩා'),
       ('ta', 'inventory', 'கையிருப்பு');
INSERT INTO `localizations` (`lang`, `key`, `value`)
VALUES ('en', 'actions', 'Actions'),
        ('si', 'actions', 'ක්‍රියා'),
        ('ta', 'actions', 'நடவடிக்கைகள்');
INSERT INTO `localizations` (`lang`, `key`, `value`)
VALUES ('en', 'orders', 'Orders'),
       ('si', 'orders', 'ඇණවුම්'),
       ('ta', 'orders', 'ஆர்டர்கள்');
INSERT INTO `localizations` (`lang`, `key`, `value`)
VALUES ('en', 'myPayouts', 'My Payouts'),
       ('si', 'myPayouts', 'මගේ ගෙවීම්'),
       ('ta', 'myPayouts', 'என் பணம்');
INSERT INTO `localizations` (`lang`, `key`, `value`)
VALUES ('en', 'analytics', 'Analytics'),
       ('si', 'analytics', 'විශ්ලේෂණ'),
       ('ta', 'analytics', 'பகுப்பாய்வுகள்');

INSERT INTO `localizations` (`lang`, `key`, `value`)
VALUES ('en', 'manageAndViewYourFarmProductsAndInventory', 'Manage and View Your Farm Products and Inventory'),
('si', 'manageAndViewYourFarmProductsAndInventory', 'ඔබේ කෘෂිකර්ම නිෂ්පාදන සහ ගබඩා කළමනාකරණය සහ දර්ශනය'),
('ta', 'manageAndViewYourFarmProductsAndInventory', 'உங்கள் விவசாய தயாரிப்புகள் மற்றும் கையிருப்புகளை நிர்வகிக்கவும் மற்றும் காண்க');

-- Farmer Store Page Keys
INSERT INTO `localizations` (`lang`, `key`, `value`)
VALUES ('en', 'by', 'By'),
       ('si', 'by', 'විසින්'),
       ('ta', 'by', 'மூலம்');

INSERT INTO `localizations` (`lang`, `key`, `value`)
VALUES ('en', 'products', 'Products'),
       ('si', 'products', 'නිෂ්පාදන'),
       ('ta', 'products', 'தயாரிப்புகள்');

INSERT INTO `localizations` (`lang`, `key`, `value`)
VALUES ('en', 'searchProducts', 'Search products...'),
       ('si', 'searchProducts', 'නිෂ්පාදන සොයන්න...'),
       ('ta', 'searchProducts', 'தயாரிப்புகளை தேடுங்கள்...');

INSERT INTO `localizations` (`lang`, `key`, `value`)
VALUES ('en', 'allCategories', 'All Categories'),
       ('si', 'allCategories', 'සියලු ප්‍රවර්ග'),
       ('ta', 'allCategories', 'அனைத்து வகைகள்');

INSERT INTO `localizations` (`lang`, `key`, `value`)
VALUES ('en', 'minPrice', 'Min Price'),
       ('si', 'minPrice', 'අවම මිල'),
       ('ta', 'minPrice', 'குறைந்த விலை');

INSERT INTO `localizations` (`lang`, `key`, `value`)
VALUES ('en', 'maxPrice', 'Max Price'),
       ('si', 'maxPrice', 'උපරිම මිල'),
       ('ta', 'maxPrice', 'அதிக விலை');

INSERT INTO `localizations` (`lang`, `key`, `value`)
VALUES ('en', 'clearFilters', 'Clear Filters'),
       ('si', 'clearFilters', 'පෙරහන් මකන්න'),
       ('ta', 'clearFilters', 'வடிகட்டிகளை அழிக்கவும்');

INSERT INTO `localizations` (`lang`, `key`, `value`)
VALUES ('en', 'noProductsFound', 'No Products Found'),
       ('si', 'noProductsFound', 'නිෂ්පාදන හමු නොවීය'),
       ('ta', 'noProductsFound', 'தயாரிப்புகள் கிடைக்கவில்லை');

INSERT INTO `localizations` (`lang`, `key`, `value`)
VALUES ('en', 'tryAdjustingFilters', 'Try adjusting your search filters to find what you\'re looking for.'),
       ('si', 'tryAdjustingFilters', 'ඔබ සොයන දේ සොයා ගැනීම සඳහා ඔබේ සෙවුම් පෙරහන් සකස් කිරීමට උත්සාහ කරන්න.'),
       ('ta', 'tryAdjustingFilters', 'நீங்கள் தேடுவதைக் கண்டறிய உங்கள் தேடல் வடிகட்டிகளை சரிசெய்ய முயற்சிக்கவும்.');

INSERT INTO `localizations` (`lang`, `key`, `value`)
VALUES ('en', 'thisFarmerHasNoProducts', 'This farmer hasn\'t added any products yet.'),
       ('si', 'thisFarmerHasNoProducts', 'මෙම ගොවියා තවමත් කිසිදු නිෂ්පාදනයක් එක් කර නැත.'),
       ('ta', 'thisFarmerHasNoProducts', 'இந்த விவசாயி இன்னும் எந்த தயாரிப்புகளையும் சேர்க்கவில்லை.');

INSERT INTO `localizations` (`lang`, `key`, `value`)
VALUES ('en', 'backToSearch', 'Back to Search'),
       ('si', 'backToSearch', 'සෙවීමට ආපසු'),
       ('ta', 'backToSearch', 'தேடলுக்கு திരும்பு');