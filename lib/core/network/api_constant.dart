class ApiConstants {
  // ✅ BASE URL
  static const String serverUrl = "https://musicplayer.rndtd.com/api/v1/";

  // ✅ AUTH
  static const String login = "${serverUrl}login";
  static const String socialLogin = "${serverUrl}social_login";
  static const String register = "${serverUrl}signup";
  static const String forgotPassword = "${serverUrl}forgot_password";
  static const String logout = "${serverUrl}logout_user_remotely";

  // ✅ PROFILE
  static const String profile = "${serverUrl}profile";
  static const String profileEdit = "${serverUrl}profile_update";
  static const String deleteAccount = "${serverUrl}account_delete";

  // ✅ HOME
  static const String home = "${serverUrl}home";
  static const String homeDetails = "${serverUrl}home_collections";
  static const String bannerSongs = "${serverUrl}home_slider_songs";
  static const String recentSongs = "${serverUrl}home_recently_songs";

  // ✅ CATEGORY, ARTIST, ALBUM, PLAYLIST
  static const String category = "${serverUrl}category";
  static const String artist = "${serverUrl}artists";
  static const String album = "${serverUrl}album";
  static const String playlist = "${serverUrl}playlist";

  // ✅ SONG LIST TYPES
  static const String latestSongs = "${serverUrl}latest_songs";
  static const String trendingSongs = "${serverUrl}trending_songs";
  static const String songsByCategory = "${serverUrl}song_by_category";
  static const String songsByAlbum = "${serverUrl}song_by_album";
  static const String songsByArtist = "${serverUrl}song_by_artists";
  static const String songsByPlaylist = "${serverUrl}song_by_playlist";

  // ✅ SONG ACTIONS
  static const String songDetails = "${serverUrl}song_details";
  static const String songView = "${serverUrl}song_view";
  static const String songDownload = "${serverUrl}song_download";
  static const String songFavourite = "${serverUrl}song_favourite";
  static const String songRate = "${serverUrl}song_rate";

  // ✅ SEARCH
  static const String search = "${serverUrl}search";
  static const String searchSingle = "${serverUrl}search_single";

  // ✅ USER INTERACTION
  static const String report = "${serverUrl}user_reports";
  static const String suggestion = "${serverUrl}user_suggestions";

  // ✅ SUBSCRIPTION & PAYMENT
  static const String checkUserPlan = "${serverUrl}check_user_plan";
  static const String subscriptionPlan = "${serverUrl}subscription_plan";
  static const String transactionList = "${serverUrl}transaction_list";
  static const String addTransaction = "${serverUrl}transaction_add";

  // ✅ RAZORPAY & PAYMENTS
  static const String razorpayOrderId = "${serverUrl}razorpay_order_id_get";
  static const String instamojoOrderId = "${serverUrl}create_instamojo_orderid";
  static const String stripeToken = "${serverUrl}stripe_token_get";
  static const String braintreeToken = "${serverUrl}get_braintree_token";
  static const String braintreeCheckout = "${serverUrl}braintree_checkout";
  static const String payuHash = "${serverUrl}get_payu_hash";
}
