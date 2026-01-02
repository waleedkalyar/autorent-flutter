const String devServer = "autobackend.servicemytaxi.com";
const String localServer = "192.168.0.139:3000";
const String autoRentServer = "dev-13.sbagh.com";
const String autoRentProductionServer = "api.autorent-me.com";
const String autoRentStagingServer = "api-staging.autorent-me.com";

//BASE & Keys
const String baseUrl = autoRentProductionServer; //";
const String baseUrlWithProtocol = "https://$autoRentProductionServer";
//const String baseUrlWithProtocolFrontEnd = "http://192.168.0.139:3000";//"http://192.168.0.139:3000";
//const String xAPIKey = "yJ0eXAiOiJKV1QiLCJhbGciOiJIUzI1NiJ9.eyJpZCI6IllvdXIgVXNlcidzIElEIiwib3RoZXIiOiJTb21lIG90aGVyIGRhdGEiLCJBUElfVElNRSI6MTU5ODQ0NTg0OX0.Q2U7PRkX_z_RSDkTuuHE0mObOXGHoqgkkM05LzMf6zc";

const appleId = "6451241886";
const playStoreId = "com.autorentcab.app";

// EndPoints
//auth
const String USER_LOGIN_ENDPOINT = "/api/auth/login";
const String USER_SIGNUP_ENDPOINT = "/api/auth/register";
const String FORGOT_PASSWORD_ENDPOINT = "/api/auth/forgotpassword";
const String VERIFY_FORGOT_PASSWORD_ENDPOINT = "api/auth/forgotpassword-verify";
const String SUBMIT_VERIFY_EMAIL_ENDPOINT = "api/auth/verifyemail";
const String RESEND_VERIFY_EMAIL_ENDPOINT = "api/auth/resend";
const String RESET_PASSWORD_ENDPOINT = "api/auth/resetpassword";
const String UPDATE_PROFILE_INFO_ENDPOINT = "api/customer/profile";
const String USER_LOGOUT_ENDPOINT = "api/customer/logout";
const String USER_DELETE_ACCOUNT_ENDPOINT = "api/auth/accountdelete";

//cars
const String CARS_LIST_ENDPOINT = "/api/rentalcar/list";
const String RENTAL_CARS_PAGINATED_LIST_ENDPOINT = "api/rentalcar/rental-cars";
const String CARS_MAKE_ENDPOINT = "api/carconfig/makes";
const String CARS_MODEL_ENDPOINT = "api/carconfig/models";
const String CARS_BODY_TYPES_ENDPOINT = "api/carconfig/bodytypes";
const String CARS_TRANSMISSION_TYPES_ENDPOINT = "api/carconfig/transmissions";
const String CARS_DOORS_ENDPOINT = "api/carconfig/doors";
const String CARS_FUEL_TYPES_ENDPOINT = "api/carconfig/fueltypes";
const String CARS_CATEGORIES_ENDPOINT = "api/carconfig/carcategories";
const String CARS_EXTRA_SERVICES_ENDPOINT = "api/carconfig/addtionalcharges";
const String CAR_DETAIL_ENDPOINT = "api/rentalcar/detail";
const String CAR_LIST_PRICE_RANGE = "api/carconfig/pricerange";
const String CAR_ENQUIRY_ENDPOINT = "api/webform/enquiry";

const String PROFILE_DETAIL_ENDPOINT = "api/customer/profiledetail";
const String GET_PROFILE_DETAIL_ENDPOINT = "api/customer/getprofile";

const String GET_OFFICE_LOCATIONS_ENDPOINT = "api/cms/officelocations";
const String GET_LEGAL_INFO_ENDPOINT = "api/cms/pagedetail";

//general
const String CONTACT_US_ENDPOINT = "api/webform/contact";
const String FEEDBACK_ENDPOINT = "api/webform/feedback";
const String COUNTRIES_ENDPOINT = "api/oc";
const String CAR_LEASE_ENDPOINT = "api/webform/carlease";
const String CORPORATE_LEASE_ENDPOINT = "api/webform/corporatelease";
const String ROADSIDE_LEASE_ENDPOINT = "api/webform/roadside";
const String SPLASH_ENDPOINT = "api/cms/splashscreens";
const String SPECIAL_OFFER_ENDPOINT = "api/cms/specialoffers";
const String PAGE_DETAILS_END_POINT = "api/cms/pagedetail";
const String DATA_ENCRYPTION_END_POINT = "api/auth/encryption";
const String DATA_DECRYPTION_END_POINT = "api/auth/decryption";
const String APP_VERSION_END_POINT = "api/appversions";

//booking
const String SUBMIT_BOOKING_ENDPOINT = "api/order/insert";
const String ORDERS_LIST_ENDPOINT = "api/customer/getorders";
const String ORDERS_DETAIL_ENDPOINT = "api/customer/getorderdetail";
const String COUPON_ENDPOINT = "api/coupon/list";
const String CHECK_COUPON_ENDPOINT = "api/coupon/check";
const String PAYMENT_METHODS_ENDPOINT = "api/paymentgateways";
const String SUBMIT_TRANSACTION_ENDPOINT = "api/auth/transaction";
const String SUBMIT_PAYMENT_ENDPOINT = "api/auth/paymentsubmit";
const String SUBMIT_EXTRA_ENDPOINT = "api/order/extension";
const String INVOICE_ENDPOINT = "api/customer/getinvoice";
const String COLLECTION_REQUEST_ENDPOINT = "api/order/requestforcollection";

//Notifications
const String APP_NOTIFICATIONS_ENDPOINT = "api/cms/appnotifications";

//data consts
const String USER_MODEL = "user-model";
const String USER_SESSION = "user-session";
const String LANGUAGE_CODE = "language-code";
const String COUNTRIES_LIST = "countries-list";
const String CURRENT_COUNTRY = "current-country";
const String IS_FIRST_TIME_LAUNCH = "is-first-time-launch";


