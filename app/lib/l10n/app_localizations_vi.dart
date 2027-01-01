// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Vietnamese (`vi`).
class AppLocalizationsVi extends AppLocalizations {
  AppLocalizationsVi([String locale = 'vi']) : super(locale);

  @override
  String get appTitle => 'NyxonFX';

  @override
  String get navOverview => 'Tổng quan';

  @override
  String get navAccounts => 'Tài khoản';

  @override
  String get navSettings => 'Cài đặt';

  @override
  String get stateConnected => 'Đã kết nối';

  @override
  String get stateConnecting => 'Đang kết nối…';

  @override
  String get stateWaiting => 'Đang chờ';

  @override
  String get waitingForAccount =>
      'Thêm một Firefox Account ở trang Tài khoản để kết nối.';

  @override
  String get waitingForEnabledAccount =>
      'Tất cả tài khoản đang tắt. Hãy bật một tài khoản ở trang Tài khoản.';

  @override
  String get stateError => 'Lỗi';

  @override
  String get stateUnknown => 'Không rõ';

  @override
  String get restartProxy => 'Khởi động lại proxy';

  @override
  String copied(String value) {
    return 'Đã sao chép $value';
  }

  @override
  String get activeAccount => 'Tài khoản đang dùng';

  @override
  String get noActiveAccount => 'Không có tài khoản đang dùng';

  @override
  String get quotaNotRead => 'Chưa có thông tin dung lượng';

  @override
  String get unlimited => 'Không giới hạn';

  @override
  String usedOf(String used, String limit) {
    return 'Đã dùng $used / $limit';
  }

  @override
  String resets(String date) {
    return 'làm mới vào $date';
  }

  @override
  String switchAt(int percent) {
    return 'Chuyển tài khoản khi đạt $percent%';
  }

  @override
  String get publicIp => 'IP công khai';

  @override
  String get testConnection => 'Kiểm tra kết nối';

  @override
  String get testing => 'Đang kiểm tra…';

  @override
  String get testFailed => 'Thất bại';

  @override
  String milliseconds(int value) {
    return '$value ms';
  }

  @override
  String get justNow => 'vừa xong';

  @override
  String minutesAgo(int n) {
    return '$n phút trước';
  }

  @override
  String hoursAgo(int n) {
    return '$n giờ trước';
  }

  @override
  String daysAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ngày trước',
    );
    return '$_temp0';
  }

  @override
  String atTime(String time) {
    return 'lúc $time';
  }

  @override
  String durationDays(int d, int h) {
    return '$d ngày $h giờ';
  }

  @override
  String durationHours(int h, int m) {
    return '$h giờ $m phút';
  }

  @override
  String durationMinutes(int m, int s) {
    return '$m phút $s giây';
  }

  @override
  String durationSeconds(int s) {
    return '$s giây';
  }

  @override
  String accountsGuide(String size) {
    return 'Mỗi Firefox Account có $size dung lượng mỗi tháng. Bạn có thể thêm nhiều tài khoản: khi một tài khoản hết, ứng dụng tự chuyển sang tài khoản tiếp theo.';
  }

  @override
  String get accountsGuideUnlimited =>
      'Tài khoản Firefox hiện có dữ liệu không giới hạn.';

  @override
  String accountsOrderNote(int percent) {
    return 'Theo thứ tự danh sách này: mỗi tài khoản đến $percent%, tài khoản cuối dùng đến khi hết dữ liệu.';
  }

  @override
  String get addAccount => 'Thêm tài khoản';

  @override
  String lowQuotaNotice(String size) {
    return 'Dung lượng của tài khoản này sắp hết. Thêm một tài khoản nữa để có thêm $size.';
  }

  @override
  String get noAccounts => 'Chưa có tài khoản';

  @override
  String get noAccountsHint => 'Thêm một Firefox Account để kết nối.';

  @override
  String get delayTestFailed =>
      'Không đo được độ trễ của máy chủ. Hãy kiểm tra internet.';

  @override
  String get delayFromLastTest => 'Từ lần kiểm tra trước';

  @override
  String get createAccountTitle => 'Chưa có Firefox Account?';

  @override
  String get createAccountHint =>
      'Hãy tạo miễn phí tại accounts.firefox.com, rồi quay lại và nhấn Thêm tài khoản.';

  @override
  String get moveUp => 'Lên trên';

  @override
  String get moveDown => 'Xuống dưới';

  @override
  String get statusActive => 'Đang dùng';

  @override
  String get statusReady => 'Sẵn sàng';

  @override
  String get statusNeedsSignIn => 'Cần đăng nhập';

  @override
  String get statusRefused => 'Bị từ chối';

  @override
  String get statusReserved => 'Dự phòng';

  @override
  String get statusUnavailable => 'Không khả dụng';

  @override
  String statusUnavailableUntil(String date) {
    return 'Không khả dụng đến $date';
  }

  @override
  String get statusDisabled => 'Đã tắt';

  @override
  String get statusEnabled => 'Đã bật';

  @override
  String get useNow => 'Dùng ngay';

  @override
  String get signInAgain => 'Đăng nhập lại';

  @override
  String reasonQuotaThreshold(int percent) {
    return 'Tài khoản này đã dùng $percent% dữ liệu, nên tài khoản tiếp theo đã thay thế.';
  }

  @override
  String get reasonQuotaExhausted =>
      'Dung lượng tháng này đã hết; sẽ dùng lại sau khi làm mới hằng tháng.';

  @override
  String get reasonSignInRequired => 'Hãy đăng nhập lại để dùng tài khoản này.';

  @override
  String get reasonSignInConfirm =>
      'Mozilla yêu cầu xác nhận đăng nhập: nhấn Đăng nhập lại (chỉ cần mã).';

  @override
  String reasonSignInFailed(String detail) {
    return 'Đăng nhập tự động thất bại ($detail). Hãy đăng nhập lại.';
  }

  @override
  String reasonSignInWait(String time) {
    return 'Lần đăng nhập tự động gần nhất ngừng hoạt động ngay sau đó; lần thử tiếp theo lúc $time.';
  }

  @override
  String reasonSignInRetry(String detail, String time) {
    return 'Đăng nhập tự động chưa hoàn tất ($detail); sẽ thử lại lúc $time.';
  }

  @override
  String get reasonNotEntitled =>
      'Mozilla đã từ chối tài khoản này. Hãy đăng nhập lại; nếu vẫn bị từ chối, Mozilla không cấp VPN cho tài khoản này (thường là tài khoản dùng email tạm), hãy thêm tài khoản khác.';

  @override
  String get more => 'Tùy chọn khác';

  @override
  String get refreshQuota => 'Cập nhật dung lượng';

  @override
  String get remove => 'Xóa';

  @override
  String get removeTitle => 'Xóa tài khoản?';

  @override
  String removeBody(String name) {
    return '$name và thông tin đăng nhập đã lưu sẽ bị xóa khỏi máy tính này. Bạn có thể thêm lại sau.';
  }

  @override
  String get unlimitedQuota => 'Dung lượng không giới hạn';

  @override
  String get signInTitle => 'Đăng nhập';

  @override
  String get signInIntro => 'Đăng nhập bằng Firefox Account.';

  @override
  String get email => 'Email';

  @override
  String get emailInvalid => 'Nhập email của tài khoản';

  @override
  String get password => 'Mật khẩu';

  @override
  String get passwordEmpty => 'Nhập mật khẩu';

  @override
  String get show => 'Hiện';

  @override
  String get hide => 'Ẩn';

  @override
  String get signIn => 'Đăng nhập';

  @override
  String get continueLabel => 'Tiếp tục';

  @override
  String get done => 'Xong';

  @override
  String get close => 'Đóng';

  @override
  String get noBrowserTitle => 'Thiết bị này không có trình duyệt';

  @override
  String get noBrowserText =>
      'Hãy mở địa chỉ này trên điện thoại hoặc máy tính:';

  @override
  String get cancel => 'Hủy';

  @override
  String get tryAgain => 'Thử lại';

  @override
  String get signingIn => 'Đang đăng nhập…';

  @override
  String get accountReady => 'Tài khoản đã sẵn sàng';

  @override
  String get accountReadyHint => 'Tài khoản đã được thêm vào cuối danh sách.';

  @override
  String get captchaLabel => 'Ký tự trong ảnh';

  @override
  String get codeLabel => 'Mã';

  @override
  String get captchaBroken => 'Không thể hiển thị ảnh CAPTCHA.';

  @override
  String stepEmailCode(String email) {
    return 'Mozilla đã gửi mã đến $email. Nhập mã vào đây.';
  }

  @override
  String get stepTotp => 'Nhập mã từ ứng dụng xác thực của bạn.';

  @override
  String stepUnblockCode(String email) {
    return 'Mozilla thấy lần đăng nhập này bất thường và đã gửi mã mở khóa đến $email. Nhập mã vào đây.';
  }

  @override
  String get stepCaptcha => 'Nhập các ký tự trong ảnh.';

  @override
  String stepEmailLink(String email) {
    return 'Mở liên kết xác nhận Mozilla đã gửi đến $email. Quá trình sẽ tự tiếp tục.';
  }

  @override
  String get signInFailed => 'Chưa thêm được tài khoản.';

  @override
  String get signInCancelled => 'Đã hủy đăng nhập.';

  @override
  String get signInNoAccount => 'Không có Firefox Account nào với email này.';

  @override
  String get signInNoAccountHint =>
      'Hãy kiểm tra email, hoặc tạo một Firefox Account miễn phí bằng email này trên trang của Mozilla, xác nhận từ hộp thư rồi thêm vào đây.';

  @override
  String get createAccountButton => 'Tạo Firefox Account';

  @override
  String get signInWrongPassword => 'Mật khẩu không đúng.';

  @override
  String get signInNoPassword =>
      'Tài khoản này chưa có mật khẩu: nó được tạo bằng đăng nhập Google hoặc Apple. Hãy đặt mật khẩu, rồi đăng nhập tại đây bằng mật khẩu đó.';

  @override
  String get setPasswordButton => 'Đặt mật khẩu';

  @override
  String get signInTooManyAttempts =>
      'Thử quá nhiều lần. Hãy đợi một lúc rồi thử lại.';

  @override
  String get signInUnblockRejected =>
      'Mã bỏ chặn không được chấp nhận. Hãy dùng mã trong email mới nhất của Mozilla.';

  @override
  String get signInWrongCode =>
      'Mã sai hoặc đã hết hạn. Hãy dùng mã trong email mới nhất của Mozilla; mã cũ không còn dùng được khi có mã mới.';

  @override
  String get signInWrongTotp =>
      'Mã sai. Nhập mã mà ứng dụng xác thực đang hiển thị.';

  @override
  String get signInTooManyCodes =>
      'Nhập sai mã quá nhiều lần. Hãy đăng nhập lại từ đầu.';

  @override
  String get signInTimedOut =>
      'Đăng nhập mất quá nhiều thời gian. Hãy bắt đầu lại.';

  @override
  String get signInNetwork =>
      'Không kết nối được tới Mozilla. Hãy kiểm tra internet rồi thử lại.';

  @override
  String get signInDns =>
      'DNS không phản hồi. Bật DNS hệ thống trong Cài đặt, hoặc đặt lại cài đặt.';

  @override
  String get coreConnecting => 'Đang kết nối với lõi…';

  @override
  String get coreLost => 'Mất kết nối với lõi. Đang thử lại…';

  @override
  String get cantReachCore => 'Không kết nối được với lõi';

  @override
  String get startingCore => 'Đang khởi động lõi…';

  @override
  String get retry => 'Thử lại';

  @override
  String errNoCore(String path) {
    return 'Không tìm thấy chương trình lõi bên cạnh ứng dụng ($path).';
  }

  @override
  String errCoreExited(String detail) {
    return 'Lõi đã dừng: $detail';
  }

  @override
  String get errNotAnswering => 'Lõi không phản hồi.';

  @override
  String get errRefused =>
      'Lõi từ chối kết nối từ ứng dụng; có thể lõi này thuộc về một bản cài đặt khác.';

  @override
  String get settingsTitle => 'Cài đặt';

  @override
  String get settingsNoMatch => 'Không có kết quả';

  @override
  String get sectionGeneral => 'Chung';

  @override
  String get language => 'Ngôn ngữ';

  @override
  String get languageSystem => 'Theo hệ thống';

  @override
  String get theme => 'Giao diện';

  @override
  String get themeSystem => 'Theo hệ thống';

  @override
  String get themeLight => 'Sáng';

  @override
  String get themeDark => 'Tối';

  @override
  String get closeBehavior => 'Khi đóng cửa sổ';

  @override
  String get closeAsk => 'Luôn hỏi';

  @override
  String get closeTray => 'Thu nhỏ xuống khay hệ thống';

  @override
  String get closeQuit => 'Thoát ứng dụng';

  @override
  String get sectionConnection => 'Kết nối';

  @override
  String get localProxy => 'Proxy cục bộ';

  @override
  String get systemProxy => 'Proxy hệ thống';

  @override
  String get sectionRouting => 'Định tuyến';

  @override
  String get routingDirect => 'Kết nối trực tiếp cho trang trong nước';

  @override
  String get routingDirectHint =>
      'Các trang và IP của quốc gia đã chọn sẽ không qua VPN: mở nhanh hơn và tiết kiệm dung lượng.';

  @override
  String get region => 'Quốc gia';

  @override
  String get regionIr => 'Iran';

  @override
  String get regionCn => 'Trung Quốc';

  @override
  String get regionRu => 'Nga';

  @override
  String get regionAf => 'Afghanistan';

  @override
  String get regionTr => 'Thổ Nhĩ Kỳ';

  @override
  String get regionId => 'Indonesia';

  @override
  String get regionBr => 'Brazil';

  @override
  String get regionNone => 'Không chọn';

  @override
  String get saved => 'Đã lưu';

  @override
  String get dataFolder => 'Thư mục dữ liệu';

  @override
  String get openFolder => 'Mở thư mục';

  @override
  String get unofficialNote =>
      'Ứng dụng không chính thức. Không liên kết với Mozilla.';

  @override
  String get closeTitle => 'Đóng cửa sổ?';

  @override
  String get closeBody =>
      'Khi thu nhỏ xuống khay hệ thống, VPN vẫn giữ kết nối. Thoát ứng dụng sẽ ngắt VPN.';

  @override
  String get rememberChoice => 'Ghi nhớ lựa chọn';

  @override
  String get minimizeToTray => 'Thu nhỏ xuống khay';

  @override
  String get quit => 'Thoát';

  @override
  String get trayOpen => 'Mở';

  @override
  String get trayQuit => 'Thoát';

  @override
  String get trayProxyOnly => 'Chỉ dịch vụ proxy';

  @override
  String get traySetSystemProxy => 'Đặt proxy hệ thống';

  @override
  String errPortInUse(String port) {
    return 'Cổng $port đang được chương trình khác sử dụng, nên ứng dụng không thể kết nối với lõi.';
  }

  @override
  String proxyPortInUse(String port) {
    return 'Cổng $port đang được chương trình khác sử dụng, nên proxy không thể khởi động.';
  }

  @override
  String get changePort => 'Đổi cổng';

  @override
  String get portDialogTitle => 'Chọn cổng';

  @override
  String portDialogBody(String port) {
    return 'Cổng $port đã bị chiếm. Một cổng trống được gợi ý bên dưới; bạn có thể nhập cổng khác.';
  }

  @override
  String get portChangeBody =>
      'Các ứng dụng kết nối tới cổng này. Hãy chọn một cổng từ 1024 đến 65535.';

  @override
  String get portLabel => 'Cổng';

  @override
  String get portInvalid => 'Nhập cổng từ 1024 đến 65535';

  @override
  String get portBusy => 'Cổng này cũng đang được dùng';

  @override
  String get portInUse => 'Một chương trình khác đang dùng cổng này';

  @override
  String get save => 'Lưu';

  @override
  String get proxyPort => 'Cổng proxy';

  @override
  String get appPort => 'Cổng ứng dụng';

  @override
  String get welcomeTitle => 'Chào mừng';

  @override
  String get welcomeBody =>
      'Chọn ngôn ngữ và quốc gia của bạn. Các trang trong nước sẽ mở trực tiếp, không qua VPN, giúp nhanh hơn và tiết kiệm dung lượng.';

  @override
  String get start => 'Bắt đầu';

  @override
  String routingSuggestTitle(String country) {
    return 'Mở trực tiếp các trang của $country?';
  }

  @override
  String routingSuggestBody(String country) {
    return 'Các trang và IP của $country sẽ mở trực tiếp, không qua VPN. Bạn có thể thay đổi trong mục Định tuyến.';
  }

  @override
  String get yes => 'Có';

  @override
  String get notNow => 'Để sau';

  @override
  String get navServers => 'Máy chủ';

  @override
  String get navLogs => 'Nhật ký';

  @override
  String get realDelay => 'Độ trễ thực';

  @override
  String noticePort(String port) {
    return 'Proxy của Mozilla không kết nối tới cổng $port. Chỉ các cổng 80, 443, 8080 và 8443 đi qua VPN.';
  }

  @override
  String get noticeCommand => 'Loại kết nối này không được VPN hỗ trợ.';

  @override
  String noticeTimes(int count, String time) {
    return '$count lần, gần nhất $time';
  }

  @override
  String get dismiss => 'Bỏ qua';

  @override
  String get modeRecommended => 'Đề xuất';

  @override
  String get modeFastest => 'Nhanh nhất';

  @override
  String get modeRecommendedHint => 'Mozilla chọn vị trí cho bạn.';

  @override
  String get modeFastestHint =>
      'Mỗi lần kết nối, chọn vị trí có độ trễ thấp nhất.';

  @override
  String get testDelay => 'Đo độ trễ thực';

  @override
  String get testingDelay => 'Đang đo… có thể mất một phút';

  @override
  String get search => 'Tìm kiếm';

  @override
  String get noAnswer => 'Không phản hồi';

  @override
  String get noLocationAnswered =>
      'Không máy chủ nào phản hồi; các máy chủ bị chặn trên mạng này. Hãy bật WARP trong Cài đặt để ứng dụng kiểm tra qua WARP.';

  @override
  String get noLocationAnsweredWarp =>
      'Không máy chủ nào phản hồi, kể cả qua WARP. Hãy thử mạng khác.';

  @override
  String get noLocationAnsweredPlain =>
      'Không máy chủ nào phản hồi. Hãy thử mạng khác.';

  @override
  String get noLocationAnsweredWarpLater =>
      'Không máy chủ nào phản hồi. WARP vẫn đang tìm đường; hãy thử lại sau ít phút.';

  @override
  String get dataUsage => 'Dữ liệu đã dùng';

  @override
  String get usageToday => 'Hôm nay';

  @override
  String get usageYesterday => 'Hôm qua';

  @override
  String get usageNone => 'Chưa dùng gì.';

  @override
  String get usageDown => 'Tải xuống';

  @override
  String get usageUp => 'Tải lên';

  @override
  String get usageVpn => 'Lưu lượng VPN';

  @override
  String get usageDirect => 'Lưu lượng trực tiếp';

  @override
  String get usageReset => 'Đặt lại dữ liệu đã dùng';

  @override
  String get usageResetTitle => 'Đặt lại dữ liệu đã dùng';

  @override
  String get usageResetBody =>
      'Thống kê dữ liệu đã dùng của tất cả các ngày sẽ bị xóa và không thể hoàn tác.';

  @override
  String get usageResetConfirm => 'Đặt lại';

  @override
  String get usageTotal => 'Tổng';

  @override
  String get usageAll => 'Tất cả';

  @override
  String get usageWeek => '7 ngày qua';

  @override
  String get usageMonth => '30 ngày qua';

  @override
  String usagePage(int page, int pages) {
    return 'Trang $page/$pages';
  }

  @override
  String get usageNewer => 'Những ngày gần hơn';

  @override
  String get usageOlder => 'Những ngày trước đó';

  @override
  String delayProgress(int done, int total) {
    return 'Đã đo $done/$total';
  }

  @override
  String get stopDelayTest => 'Dừng';

  @override
  String testedAgo(String ago) {
    return 'Đã đo $ago';
  }

  @override
  String delaySummary(int answered, int total) {
    return '$answered / $total đã phản hồi';
  }

  @override
  String get noServers =>
      'Chưa có máy chủ. Danh sách sẽ hiện khi lõi kết nối được với Mozilla.';

  @override
  String get levelAll => 'Tất cả';

  @override
  String get filter => 'Lọc';

  @override
  String get follow => 'Tự động cuộn';

  @override
  String get clear => 'Xóa';

  @override
  String get copyAll => 'Sao chép';

  @override
  String get logsCopied => 'Đã sao chép nhật ký';

  @override
  String get noLogs => 'Chưa có dòng nhật ký nào.';

  @override
  String get sectionAccounts => 'Tự động chuyển tài khoản';

  @override
  String get switchThreshold => 'Chuyển tài khoản khi đạt';

  @override
  String get switchThresholdHint =>
      'Khi dung lượng đã dùng đạt mức này, ứng dụng chuyển sang tài khoản tiếp theo.';

  @override
  String get signInMethod => 'Phương thức đăng nhập';

  @override
  String get signInMethodBrowser => 'Đăng nhập qua trình duyệt';

  @override
  String get signInMethodApi => 'Đăng nhập trực tiếp';

  @override
  String get browserSignInBroken => 'Không thể mở trang đăng nhập.';

  @override
  String get browserSignInBlocked =>
      'Mozilla chưa hoàn tất bước cuối để thêm tài khoản (HTTP 406).';

  @override
  String get browserSignInFallback => 'Đăng nhập bằng email và mật khẩu';

  @override
  String get backupExport => 'Lưu bản sao lưu';

  @override
  String get backupImport => 'Nhập bản sao lưu';

  @override
  String backupSaved(String name) {
    return 'Đã lưu: $name';
  }

  @override
  String get backupImportTitle => 'Thêm các tài khoản này?';

  @override
  String get backupAccountExists =>
      'Đã có sẵn; thông tin đăng nhập sẽ lấy từ tệp';

  @override
  String get backupImportAction => 'Thêm';

  @override
  String backupImported(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Đã thêm $count tài khoản',
    );
    return '$_temp0';
  }

  @override
  String get sectionDns => 'DNS';

  @override
  String get dnsPreset => 'Máy chủ DNS';

  @override
  String get dnsSystem => 'Hệ thống';

  @override
  String get dnsAuto => 'Tự động (Cloudflare, Google, Quad9)';

  @override
  String get dnsCustom => 'Tùy chỉnh';

  @override
  String get dnsCustomHint =>
      'Mỗi dòng một máy chủ: https://…/dns-query, tls://…, hoặc một địa chỉ IP.';

  @override
  String get dnsFallback => 'Dùng DNS hệ thống làm dự phòng';

  @override
  String get testDns => 'Kiểm tra DNS';

  @override
  String get transport => 'Giao thức';

  @override
  String get transportH3 => 'HTTP/3 (QUIC)';

  @override
  String get ipVersion => 'Phiên bản IP';

  @override
  String get ipVersionAuto => 'Tự động (IPv4 trước, rồi IPv6)';

  @override
  String get ipVersionDual => 'Cả hai cùng lúc (dual-stack)';

  @override
  String get ipVersionV6First => 'IPv6 trước, rồi IPv4';

  @override
  String get ipVersionV4 => 'Chỉ IPv4';

  @override
  String get ipVersionV6 => 'Chỉ IPv6';

  @override
  String get tunMtu => 'MTU';

  @override
  String get tunMtuHint =>
      'Kích thước gói của giao diện VPN, từ 1280 đến 9000. Để trống: tự động.';

  @override
  String get tunMtuInvalid => 'Một số từ 1280 đến 9000, hoặc để trống';

  @override
  String get transportH2 => 'HTTP/2 (TCP)';

  @override
  String get transportH1 => 'HTTP/1.1 (TLS)';

  @override
  String get directRules => 'Trực tiếp';

  @override
  String get directRulesHint =>
      'Các trang và địa chỉ trong danh sách này mở không qua VPN, trực tiếp bằng internet của bạn.';

  @override
  String get restoreRegionRules => 'Khôi phục quy tắc của quốc gia';

  @override
  String get blockRules => 'Chặn';

  @override
  String get blockRulesHint =>
      'Các trang và địa chỉ trong danh sách này bị chặn: ví dụ quảng cáo, hoặc những trang bạn không bao giờ muốn mở.';

  @override
  String get proxyRules => 'Luôn qua proxy';

  @override
  String get proxyRulesHint =>
      'Các trang và địa chỉ trong danh sách này luôn đi qua proxy, kể cả khi chúng cũng có trong danh sách Trực tiếp hoặc Chặn.';

  @override
  String get rulesTitle => 'Quy tắc';

  @override
  String get ruleSyntaxTitle => 'Cách viết quy tắc';

  @override
  String get resolveDomains => 'Áp dụng quy tắc IP cho tên miền';

  @override
  String get routingLists => 'Tệp geo';

  @override
  String routingMissingTags(String rules) {
    return 'Bị bỏ qua vì danh sách không có thẻ này: $rules. Nguồn danh sách khác có thể có.';
  }

  @override
  String get listSourceNoIranTitle => 'Danh sách này chưa đủ cho Iran';

  @override
  String listSourceNoIran(String source, String better) {
    return '$source không có danh sách các trang của Iran, nên chúng đi qua VPN. Với Iran, $better tốt hơn.';
  }

  @override
  String get listSourceNoIranConfirm => 'Vẫn dùng';

  @override
  String get listSource => 'Nguồn danh sách';

  @override
  String get listSourceCustom => 'Nhập thủ công';

  @override
  String listsUpdatedAgo(String ago) {
    return 'Cập nhật $ago';
  }

  @override
  String get updateLists => 'Cập nhật tệp geo';

  @override
  String get listsUpdated => 'Đã cập nhật tệp geo.';

  @override
  String get testDestination => 'Kiểm tra định tuyến';

  @override
  String get destinationHint => 'Tên miền, địa chỉ hoặc URL';

  @override
  String get check => 'Kiểm tra';

  @override
  String get routeDirect => 'Đi trực tiếp';

  @override
  String get routeProxy => 'Đi qua VPN';

  @override
  String get routeBlock => 'Bị chặn';

  @override
  String ruleMatched(String rule) {
    return 'Quy tắc: $rule';
  }

  @override
  String get portRefusedNote => 'Proxy của Mozilla không kết nối tới cổng này.';

  @override
  String get sectionAdvanced => 'Nâng cao';

  @override
  String get tlsFragment => 'Phân mảnh TLS';

  @override
  String get tlsFragmentAuto => 'Tự động';

  @override
  String get tlsFragmentAutoHint =>
      'Thử các cách khác nếu kết nối thông thường thất bại.';

  @override
  String get tlsFragmentOff => 'Tắt';

  @override
  String get tlsFragmentFirstByte => 'Byte đầu tiên';

  @override
  String get tlsFragmentSni => 'Tên máy chủ (SNI)';

  @override
  String get tlsFragmentFirstByteHint =>
      'Tách phần đầu TLS tại byte đầu tiên (0x16)';

  @override
  String get tlsFragmentSniHint => 'Chia tên máy chủ (SNI) thành nhiều gói TCP';

  @override
  String get tlsFragmentRecord => 'Bản ghi TLS';

  @override
  String get tlsFragmentRecordHint =>
      'Chia tên máy chủ (SNI) thành hai bản ghi TLS';

  @override
  String get tlsFragmentOffHint => 'Kết nối TLS thông thường';

  @override
  String get sectionBypass => 'Nếu Mozilla bị chặn';

  @override
  String get sharedRelay => 'Chuyển tiếp dùng chung';

  @override
  String get sharedRelayHint =>
      'Dùng máy chủ chuyển tiếp dùng chung của ứng dụng nếu Mozilla chặn khu vực của bạn. Máy chủ chuyển tiếp cá nhân đang bật được ưu tiên.';

  @override
  String get personalRelay => 'Chuyển tiếp cá nhân';

  @override
  String get apiRelay => 'Máy chủ chuyển tiếp';

  @override
  String get apiRelayUse => 'Dùng máy chủ chuyển tiếp';

  @override
  String get apiRelayHint =>
      'Cloudflare Worker của riêng bạn, hoặc relay.php trên hosting của bạn.\nChỉ dùng khi Mozilla không trả lời trực tiếp: đăng nhập, tài khoản và danh sách máy chủ đi qua nó, không phải lưu lượng VPN.';

  @override
  String get upstreamProxy => 'Proxy thượng nguồn';

  @override
  String get upstreamProxyOn => 'Proxy thượng nguồn đang bật';

  @override
  String get upstreamProxyAddress => 'Địa chỉ proxy';

  @override
  String get upstreamProxyPort => 'Cổng';

  @override
  String get upstreamProxyHint =>
      'Kết nối đến Mozilla đi qua proxy này, dành cho các mạng chặn hoặc làm chậm Mozilla.\nNếu proxy chạy trên thiết bị này, hãy để nó ngoài VPN.';

  @override
  String get upstreamProxyInvalid => 'Nhập địa chỉ proxy, ví dụ 127.0.0.1.';

  @override
  String get upstreamProxyInvalidPort => 'Nhập cổng từ 1 đến 65535.';

  @override
  String get upstreamProxyOwn =>
      'Đó là proxy của chính ứng dụng này. Hãy nhập proxy khác.';

  @override
  String get apiRelayInvalid => 'Phải là địa chỉ https://.';

  @override
  String get listenAddress => 'Quyền truy cập proxy';

  @override
  String get listenLocal => '127.0.0.1 · chỉ thiết bị này';

  @override
  String get listenAll => '0.0.0.0 · mọi mạng (LAN)';

  @override
  String get proxyUsername => 'Tên người dùng proxy';

  @override
  String get proxyPassword => 'Mật khẩu proxy';

  @override
  String get proxyLoginHint =>
      'Các ứng dụng phải dùng thông tin này để kết nối. Để trống cả hai nếu không cần xác thực.';

  @override
  String get loginBothOrNone => 'Điền cả hai, hoặc để trống cả hai.';

  @override
  String get proxyLogin => 'Xác thực proxy';

  @override
  String get idleSleep => 'Tạm dừng khi không dùng sau';

  @override
  String get sleepNever => 'Không bao giờ';

  @override
  String sleepMinutes(int count) {
    return '$count phút';
  }

  @override
  String get sleepHour => '1 giờ';

  @override
  String get showPublicIp => 'Hiện IP công khai';

  @override
  String get speedInNotification => 'Hiện tốc độ trong thông báo';

  @override
  String get showAppModeSwitch => 'Chuyển nhanh chế độ VPN';

  @override
  String get liveTraffic => 'Tốc độ hiện tại';

  @override
  String get totalTraffic => 'Tổng lưu lượng';

  @override
  String get verboseLogs => 'Nhật ký chi tiết';

  @override
  String get webDashboard => 'Bảng điều khiển web';

  @override
  String get webDashboardOpen => 'Mở';

  @override
  String get webDashboardHint => 'Cài đặt nâng cao và thêm công cụ';

  @override
  String numberInvalid(int min, int max) {
    return 'Nhập một số từ $min đến $max';
  }

  @override
  String get notifySwitchedTitle => 'Đã chuyển tài khoản';

  @override
  String notifySwitchedBody(String name) {
    return 'Đang dùng $name.';
  }

  @override
  String get notifySignInTitle => 'Cần đăng nhập';

  @override
  String get notifySignInBody =>
      'Một tài khoản cần đăng nhập lại ở trang Tài khoản.';

  @override
  String get navAbout => 'Giới thiệu';

  @override
  String get appVersionLabel => 'Phiên bản ứng dụng';

  @override
  String get coreVersionLabel => 'Phiên bản lõi';

  @override
  String get checkUpdates => 'Kiểm tra cập nhật';

  @override
  String get checkingUpdates => 'Đang kiểm tra…';

  @override
  String get upToDate => 'Bạn đang dùng phiên bản mới nhất.';

  @override
  String updateAvailable(String version) {
    return 'Đã có phiên bản mới $version.';
  }

  @override
  String updateRequired(String version) {
    return 'Vui lòng cập nhật lên phiên bản $version. Bản cập nhật này là bắt buộc.';
  }

  @override
  String get download => 'Tải xuống';

  @override
  String updateCheckFailed(String error) {
    return 'Không thể kiểm tra cập nhật: $error';
  }

  @override
  String get updateCheckNoNetwork =>
      'Không thể kết nối tới GitHub. Hãy kiểm tra kết nối internet và thử lại.';

  @override
  String get updateNow => 'Cập nhật';

  @override
  String updateDownloading(String version) {
    return 'Đang tải phiên bản $version…';
  }

  @override
  String updateReady(String version) {
    return 'Phiên bản $version đã sẵn sàng để cài đặt.';
  }

  @override
  String updateInstalling(String version) {
    return 'Đang cài đặt phiên bản $version. Ứng dụng sẽ đóng và mở lại.';
  }

  @override
  String updateFailed(String version) {
    return 'Không thể cập nhật lên phiên bản $version.';
  }

  @override
  String updateDone(String version) {
    return 'Đã cập nhật lên phiên bản $version.';
  }

  @override
  String updateRolledBack(String version) {
    return 'Bản cập nhật lên phiên bản $version chưa hoàn tất nên ứng dụng đã quay về phiên bản trước.';
  }

  @override
  String updateDenied(String version) {
    return 'Hệ thống không cho ứng dụng thay tệp của nó, nên phiên bản $version chưa được cài. Hãy tải về và tự cài đặt.';
  }

  @override
  String updateDeniedMac(String version) {
    return 'macOS không cho ứng dụng tự cập nhật lên phiên bản $version. Hãy cho phép NyxonFX trong System Settings › Privacy & Security › App Management, hoặc tải phiên bản mới.';
  }

  @override
  String get repoNotSet => 'Chưa thiết lập kho GitHub.';

  @override
  String get sourceCode => 'Mã nguồn';

  @override
  String get tapToConnect => 'Nhấp để kết nối';

  @override
  String get tapToDisconnect => 'Nhấp để ngắt kết nối';

  @override
  String get startOnBoot => 'Khởi động cùng hệ thống';

  @override
  String get connectOnStartup => 'Tự động kết nối khi khởi động';

  @override
  String get autostartShowsWindow => 'Hiện cửa sổ ứng dụng';

  @override
  String get proxyServiceActive => 'Dịch vụ proxy đang hoạt động';

  @override
  String get navHome => 'Trang chủ';

  @override
  String get groupApp => 'Ứng dụng';

  @override
  String get groupNetwork => 'Mạng';

  @override
  String get stateOff => 'Đã ngắt kết nối';

  @override
  String get tapToConnectPhone => 'Chạm để kết nối';

  @override
  String get tapToDisconnectPhone => 'Chạm để ngắt kết nối';

  @override
  String get tapToConnectTv => 'Nhấn OK để kết nối';

  @override
  String get tapToDisconnectTv => 'Nhấn OK để ngắt kết nối';

  @override
  String lanAddress(String address) {
    return 'LAN $address';
  }

  @override
  String get recommendedLocation => 'Vị trí đề xuất';

  @override
  String dataLeftOf(String limit) {
    return '/ $limit';
  }

  @override
  String get homeLocation => 'Vị trí';

  @override
  String get connectedTo => 'Đã kết nối tới';

  @override
  String get vpnNotAllowed =>
      'VPN cần sự cho phép của bạn. Chạm nút lần nữa và cho phép.';

  @override
  String get dataUsedTitle => 'Dung lượng đã dùng';

  @override
  String get monthlyData => 'Dữ liệu';

  @override
  String get bypassApps => 'Proxy theo ứng dụng';

  @override
  String get appClipboardImport => 'Nhập từ bảng tạm';

  @override
  String get appClipboardExport => 'Xuất vào bảng tạm';

  @override
  String get appClipboardUnavailable => 'Không thể truy cập bảng tạm.';

  @override
  String get appClipboardNoMatches =>
      'Không có ứng dụng đã cài đặt nào khớp với tên gói trong bảng tạm.';

  @override
  String get appClipboardMerge => 'Gộp';

  @override
  String get appClipboardReplace => 'Thay thế';

  @override
  String appClipboardImportPrompt(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Tìm thấy $count ứng dụng đã cài đặt phù hợp. Thêm chúng vào danh sách hiện tại hay thay thế danh sách?',
    );
    return '$_temp0';
  }

  @override
  String appClipboardImported(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Đã nhập $count ứng dụng.',
    );
    return '$_temp0';
  }

  @override
  String appClipboardExported(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Đã sao chép $count tên gói.',
    );
    return '$_temp0';
  }

  @override
  String get connectRetrying => 'Không thể kết nối. Hãy kiểm tra internet.';

  @override
  String get failUnreachable =>
      'Không thể kết nối đến máy chủ của Mozilla. Hãy thử kết nối internet khác.';

  @override
  String get failUpstreamProxy =>
      'Không thể kết nối đến Mozilla qua proxy thượng nguồn. Hãy kiểm tra xem proxy có đang chạy không.';

  @override
  String get failInsideVpn => 'Internet này đã đi qua một VPN. Hãy tắt nó.';

  @override
  String get failRefused =>
      'Máy chủ Mozilla đã từ chối kết nối. Hãy thử lại sau vài phút.';

  @override
  String get failLocationRefused =>
      'Quốc gia này không mở cho tài khoản của bạn. Hãy chọn quốc gia khác.';

  @override
  String get useRecommendedLocation => 'Dùng vị trí đề xuất';

  @override
  String exitMismatch(String exit, String chosen) {
    return 'Bạn đã chọn $chosen, nhưng IP của bạn ở $exit.';
  }

  @override
  String get failSignIn =>
      'Phiên đăng nhập của tài khoản này đã hết hạn. Hãy đăng nhập lại ở trang Tài khoản.';

  @override
  String get failQuota =>
      'Dung lượng tháng này đã hết. Hãy thêm tài khoản khác.';

  @override
  String get failNotEntitled =>
      'Mozilla không cho tài khoản này dùng VPN. Hãy thêm tài khoản khác.';

  @override
  String get failRegion =>
      'Mozilla không cung cấp dịch vụ tại quốc gia của bạn.';

  @override
  String get failServer =>
      'Dịch vụ Mozilla đang gặp sự cố tạm thời. Ứng dụng sẽ tự thử lại.';

  @override
  String get failNoAccount =>
      'Không có tài khoản nào sẵn sàng. Hãy mở trang Tài khoản.';

  @override
  String get failTestSite =>
      'Đã kết nối máy chủ nhưng không mở được trang web. Hãy thử quốc gia khác.';

  @override
  String get failOther => 'Không thể kết nối. Hãy thử lại.';

  @override
  String get failNoInternet =>
      'Không có internet. Hãy kiểm tra Wi-Fi hoặc dữ liệu di động.';

  @override
  String get waitingForNetwork => 'Đang chờ kết nối internet…';

  @override
  String proxyStartFailed(String port) {
    return 'Không thể khởi động proxy trên cổng $port. Hãy chọn cổng khác.';
  }

  @override
  String get connectionSettings => 'Cài đặt kết nối';

  @override
  String get appModeExclude => 'Ứng dụng đã chọn không qua VPN';

  @override
  String get appModeInclude => 'Chỉ ứng dụng đã chọn qua VPN';

  @override
  String get appModeExcludeHint =>
      'Ứng dụng đã chọn kết nối trực tiếp, không qua VPN: ví dụ ứng dụng ngân hàng chặn IP nước ngoài.';

  @override
  String get appModeIncludeHint =>
      'Chỉ các ứng dụng đã chọn đi qua VPN; các ứng dụng khác kết nối trực tiếp.';

  @override
  String get modeAllApps => 'Tất cả ứng dụng';

  @override
  String get modeAllAppsHint => 'Tất cả ứng dụng đi qua VPN';

  @override
  String get modeSelectedApps => 'Ứng dụng đã chọn';

  @override
  String get modeSelectedAppsHint => 'Chỉ ứng dụng đã chọn';

  @override
  String selectedAppsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ứng dụng qua VPN',
    );
    return '$_temp0';
  }

  @override
  String bypassAppsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ứng dụng kết nối trực tiếp',
    );
    return '$_temp0';
  }

  @override
  String get allTrafficThroughVpn =>
      'Toàn bộ lưu lượng của điện thoại đi qua VPN.';

  @override
  String fromRegionList(String region) {
    return 'Gợi ý: có trong danh sách $region';
  }

  @override
  String get modeProxy => 'Proxy';

  @override
  String get connectionMode => 'Chế độ kết nối';

  @override
  String get modeProxyHint =>
      'Chỉ những ứng dụng được cài đặt dùng proxy mới đi qua proxy.';

  @override
  String get modeSystemProxyHint => 'Windows và hầu hết ứng dụng đi qua proxy.';

  @override
  String get modeSystemProxyHintOther =>
      'Trình duyệt và hầu hết ứng dụng đi qua proxy.';

  @override
  String get suggestedApps => 'Ứng dụng gợi ý';

  @override
  String get showSystemApps => 'Hiện ứng dụng hệ thống';

  @override
  String suggestedAdded(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Đã chọn $count ứng dụng gợi ý',
      one: 'Đã chọn 1 ứng dụng gợi ý',
      zero: 'Các ứng dụng gợi ý đã được chọn sẵn',
    );
    return '$_temp0';
  }

  @override
  String get autoSection => 'Tự động';

  @override
  String get locationsSection => 'Vị trí';

  @override
  String get dnsSummaryOk => 'DNS mã hóa hoạt động tốt';

  @override
  String dnsSummaryFailed(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Không phân giải được $count tên miền',
      one: 'Không phân giải được 1 tên miền',
    );
    return '$_temp0';
  }

  @override
  String dnsVia(String server) {
    return 'qua $server';
  }

  @override
  String dnsSummaryDiffers(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'DNS của mạng bạn trả về địa chỉ bị lọc cho $count tên miền. Ứng dụng không dùng DNS đó cho các tên miền này.',
      one: 'DNS của mạng bạn trả về địa chỉ bị lọc cho 1 tên miền. Ứng dụng không dùng DNS đó cho tên miền này.',
    );
    return '$_temp0';
  }

  @override
  String get dnsAnswer => 'Kết quả:';

  @override
  String get dnsNetworkAnswer => 'DNS của mạng:';

  @override
  String get dnsFiltered => 'bị lọc';

  @override
  String get rulesSyntaxTitle => 'Mỗi dòng một quy tắc';

  @override
  String get ruleDomain => 'Trang web và các tên miền con';

  @override
  String get ruleFull => 'Đúng chính xác tên miền này';

  @override
  String get ruleKeyword => 'Tên miền chứa từ khóa này';

  @override
  String get ruleGeosite => 'Các trang của một thẻ trong tệp geo';

  @override
  String get ruleGeoip => 'Các địa chỉ của một quốc gia trong tệp geo';

  @override
  String get ruleIp => 'Một địa chỉ hoặc một mạng';

  @override
  String get modeVpn => 'VPN';

  @override
  String get modeProxyOnly => 'Chỉ proxy';

  @override
  String get noNetwork =>
      'Không có kết nối internet. Hãy bật Wi-Fi hoặc dữ liệu di động.';

  @override
  String get blockAds => 'Chặn quảng cáo';

  @override
  String systemProxyTakenBy(String address) {
    return 'Một chương trình khác đã đặt proxy hệ thống thành $address, nên lưu lượng không đi qua VPN.';
  }

  @override
  String get systemProxyTakenOff =>
      'Một chương trình khác đã tắt proxy hệ thống, nên lưu lượng không đi qua VPN.';

  @override
  String get setSystemProxyAgain => 'Đặt lại';

  @override
  String get modeTun => 'TUN';

  @override
  String modeTunHint(String os) {
    return 'Toàn bộ lưu lượng của $os đi qua VPN.';
  }

  @override
  String get osWindows => 'Windows';

  @override
  String get osLinux => 'Linux';

  @override
  String get osMacos => 'macOS';

  @override
  String get tunInstallWaiting => 'Đang chờ cho phép cài đặt dịch vụ TUN…';

  @override
  String get tunInstallCancelled =>
      'Chế độ TUN cần quyền quản trị một lần. Quyền không được cấp nên chế độ không thay đổi.';

  @override
  String tunInstallFailed(String error) {
    return 'Không thể cài đặt dịch vụ TUN: $error';
  }

  @override
  String get tunStarting => 'Đang bật chế độ TUN…';

  @override
  String get tunFailed => 'Không bật được chế độ TUN. Đang thử lại…';

  @override
  String get tunLost => 'Chế độ TUN đã dừng bất ngờ. Đang thử lại…';

  @override
  String get tunNotRunning => 'Dịch vụ TUN không chạy. Đang thử lại…';

  @override
  String get tunMissing => 'Dịch vụ TUN chưa được cài đặt.';

  @override
  String get tunOutdated =>
      'Dịch vụ TUN cũ hơn ứng dụng này. Hãy cài đặt lại để dùng chế độ TUN.';

  @override
  String get tunAppOutdated =>
      'Dịch vụ TUN mới hơn ứng dụng này. Hãy cập nhật ứng dụng để dùng chế độ TUN.';

  @override
  String get tunBusy => 'Một bản NyxonFX khác đang dùng chế độ TUN.';

  @override
  String get tunNoDriver =>
      'Trình điều khiển TUN của hệ thống không khả dụng. Hãy khởi động lại máy tính rồi thử lại.';

  @override
  String get tunInstall => 'Cài đặt';

  @override
  String get tunInstallAgain => 'Cài đặt lại';

  @override
  String get trayTunMode => 'Chế độ TUN (mọi ứng dụng)';

  @override
  String get removeTunService => 'Gỡ dịch vụ TUN';

  @override
  String get removeTunServiceHint =>
      'Gỡ dịch vụ hệ thống mà chế độ TUN dùng. Chọn lại TUN sẽ cài đặt lại dịch vụ.';

  @override
  String get tunServiceRemoved => 'Đã gỡ dịch vụ TUN.';

  @override
  String get tunInstallPrompt => 'NyxonFX muốn cài đặt dịch vụ cho chế độ TUN.';

  @override
  String get tunRemovePrompt => 'NyxonFX muốn gỡ dịch vụ của chế độ TUN.';

  @override
  String tunRemoveFailed(String error) {
    return 'Không thể gỡ dịch vụ TUN: $error';
  }

  @override
  String get sectionTun => 'Cài đặt TUN';

  @override
  String get tunPrograms => 'Chương trình không qua VPN';

  @override
  String get tunProgramsHint =>
      'Kết nối trực tiếp, không qua Mozilla. Chỉ dành cho chương trình chạy được mà không cần VPN.';

  @override
  String get tunProgramsEmpty => 'Chưa có chương trình nào.';

  @override
  String get addProgram => 'Thêm chương trình';

  @override
  String get programFiles => 'Chương trình';

  @override
  String get tunProgramAll => 'Mọi lưu lượng đi thẳng';

  @override
  String get tunProgramAllHint => 'Toàn bộ chương trình kết nối trực tiếp.';

  @override
  String get tunProgramUdp => 'Chỉ UDP đi thẳng';

  @override
  String get tunProgramUdpHint =>
      'Chỉ UDP của nó kết nối trực tiếp; phần còn lại qua VPN.';

  @override
  String get udpNoticeSetting => 'Thông báo UDP bị chặn';

  @override
  String udpNoticeBody(String program) {
    return 'Lưu lượng UDP của $program không đi qua VPN.';
  }

  @override
  String upstreamLoopBody(String address) {
    return 'Proxy thượng nguồn $address nằm trên máy này, nhưng không tìm thấy chương trình của nó. Hãy thêm nó vào “Chương trình không qua VPN” (Cài đặt, TUN), nếu không các kết nối của nó sẽ quay vòng lại VPN.';
  }

  @override
  String upstreamLoopBodyMac(String address) {
    return 'Proxy thượng nguồn $address nằm trên máy này, và ở chế độ TUN các kết nối của nó quay vòng lại VPN. Hãy dùng chế độ proxy hệ thống, hoặc proxy trên thiết bị khác.';
  }

  @override
  String get dontShowAgain => 'Không hiện lại';

  @override
  String get addRunningProgram => 'Từ các chương trình đang chạy';

  @override
  String get addProgramFile => 'Chọn tệp…';

  @override
  String get addProgramName => 'Nhập tên…';

  @override
  String get programNameHint =>
      'Tên tệp của chương trình, ví dụ steam.exe; * nghĩa là văn bản bất kỳ (steam* là mọi chương trình của Steam).';

  @override
  String get runningProgramsEmpty =>
      'Không có chương trình nào khác đang chạy.';

  @override
  String get tabLog => 'Nhật ký';

  @override
  String get tabConnections => 'Kết nối';

  @override
  String get connectionsEmpty => 'Chưa có kết nối nào.';

  @override
  String connectionsOpen(int count) {
    return '$count đang mở';
  }

  @override
  String get connTime => 'Thời gian';

  @override
  String get connRoute => 'Quy tắc';

  @override
  String get connDestination => 'Đích';

  @override
  String get connInbound => 'Đầu vào';

  @override
  String get connProtocol => 'Giao thức';

  @override
  String get connColumns => 'Cột';

  @override
  String get connTraffic => 'Lưu lượng';

  @override
  String get connDuration => 'Thời lượng';

  @override
  String get connRouteVpn => 'Proxy';

  @override
  String get connRouteDirect => 'Trực tiếp';

  @override
  String get connRouteBlocked => 'Bị chặn';

  @override
  String get connRoutePort => 'Cổng bị từ chối';

  @override
  String get connRouteFailed => 'Thất bại';

  @override
  String get testRelay => 'Kiểm tra relay';

  @override
  String get relayTestTitle => 'Kiểm tra tình trạng relay';

  @override
  String get relayTestHint =>
      'Chỉ kiểm tra relay. Không gửi yêu cầu tới Mozilla hoặc thông tin tài khoản.';

  @override
  String get relayTestPassed => 'Relay đã sẵn sàng';

  @override
  String get relayTestFailed => 'Không thể xác nhận tình trạng relay';

  @override
  String get relayTestCopy => 'Sao chép báo cáo';

  @override
  String get relayTestInterrupted =>
      'Kiểm tra kết thúc trước khi nhận được kết quả đầy đủ.';

  @override
  String get warp => 'WARP';

  @override
  String get warpHint =>
      'Khi mạng của bạn chặn Mozilla, kết nối đi qua WARP của Cloudflare.';

  @override
  String get warpUnavailable => 'Phiên bản này không có WARP.';

  @override
  String get warpServer => 'Máy chủ WARP';

  @override
  String get warpSitesSee => 'Trang web thấy';

  @override
  String get warpLog => 'Nhật ký WARP';

  @override
  String get warpHelped => 'Đã kết nối qua WARP';

  @override
  String get warpNetwork => 'Mạng của bạn';

  @override
  String get warpTest => 'Kiểm tra WARP';

  @override
  String get warpTesting => 'Đang kiểm tra…';

  @override
  String get warpTestFailed => 'Không hoạt động';

  @override
  String get connRouteWarp => 'WARP';

  @override
  String get warpExit => 'Lối ra riêng của WARP';

  @override
  String get warpLogCopy => 'Sao chép nhật ký';

  @override
  String get warpLogClear => 'Xóa nhật ký';

  @override
  String get warpPath => 'Đường kết nối';

  @override
  String get warpOnlyWarnTitle => 'Chỉ dùng WARP?';

  @override
  String get warpOnlyWarn =>
      'Mozilla sẽ không được dùng và mọi kết nối sẽ đi qua WARP. Bạn chắc chứ?';

  @override
  String get warpOnlyConfirm => 'Bật';

  @override
  String get warpAdvanced => 'Cài đặt WARP';

  @override
  String get warpSni => 'SNI';

  @override
  String get warpSniInvalid => 'Nhập tên miền như chatgpt.com';

  @override
  String get warpEndpoint => 'Endpoint';

  @override
  String get warpEndpointInvalid => 'Nhập IP và cổng như 162.159.198.1:443';

  @override
  String get warpWay => 'Fragment';

  @override
  String get warpSniSuggested => 'Tên gợi ý';

  @override
  String get warpSniInUse => 'đang dùng';

  @override
  String get warpScan => 'Scan mode';

  @override
  String get warpMtu => 'MTU';

  @override
  String get warpMtuInvalid => 'Một số từ 576 đến 1500';

  @override
  String get warpFingerprint => 'TLS fingerprint';

  @override
  String get warpTransport => 'Transport';

  @override
  String get warpNoize => 'Obfuscation profile';

  @override
  String get warpNoizeH3Only => 'Chỉ với HTTP/3';

  @override
  String get warpServices => 'Ứng dụng đi qua WARP';

  @override
  String get warpServicesHint =>
      'Mọi thứ bạn chọn hoặc thêm ở đây đi qua WARP thay vì Mozilla. Khi WARP chưa kết nối, chúng đi qua Mozilla.';

  @override
  String get serviceTelegram => 'Telegram';

  @override
  String get serviceInstagram => 'Instagram';

  @override
  String get serviceWhatsapp => 'WhatsApp';

  @override
  String get serviceYoutube => 'YouTube';

  @override
  String get warpRules => 'Trang khác';

  @override
  String get warpRulesHint => 'Tên miền hoặc IP, mỗi dòng một';

  @override
  String get warpOtherPorts => 'Cổng Mozilla không hỗ trợ';

  @override
  String get warpOtherPortsHint =>
      'Lưu lượng TCP và UDP trên các cổng này đi qua WARP.';

  @override
  String get failWarp => 'WARP đang tìm đường kết nối. Vui lòng chờ.';

  @override
  String get upstreamProxyTest => 'Kiểm tra';

  @override
  String get upstreamProxyWorks => 'Proxy hoạt động';

  @override
  String get upstreamProxyNoAnswer =>
      'Không nhận được phản hồi qua proxy này. Hãy kiểm tra địa chỉ, cổng và thông tin đăng nhập.';

  @override
  String get warpMode => 'Chế độ WARP';

  @override
  String get warpModeAuto => 'Tự động';

  @override
  String get warpModeAutoHint =>
      'Kết nối trực tiếp tới Mozilla trước, nếu không được thì qua WARP.';

  @override
  String get warpModeAlways => 'Luôn qua WARP';

  @override
  String get warpModeAlwaysHint => 'Kết nối tới Mozilla luôn đi qua WARP.';

  @override
  String get warpModeOnly => 'Chỉ WARP';

  @override
  String get warpModeOnlyHint => 'Bỏ qua Mozilla và mọi thứ đi qua WARP.';

  @override
  String get warpModeOff => 'Tắt';

  @override
  String get warpModeOffHint => 'Không dùng WARP.';

  @override
  String get failWarpGaveUp => 'WARP không kết nối được. Hãy thử lại.';

  @override
  String get resetSettings => 'Đặt lại cài đặt';

  @override
  String get resetSettingsText =>
      'Bạn có chắc muốn quay lại cài đặt mặc định không?';

  @override
  String get reset => 'Đặt lại';

  @override
  String get resetSettingsDone => 'Đã đặt lại cài đặt';

  @override
  String get nyxConnect => 'Connect';

  @override
  String get nyxDisconnect => 'Disconnect';

  @override
  String get nyx3dDepth => '3D depth effects';

  @override
  String get nyxAcceptContinue => 'Accept & Continue';

  @override
  String get nyxAcceptNeeded => 'Accept the rules to continue.';

  @override
  String get nyxAcceptTerms => 'I accept the rules';

  @override
  String get nyxAccountsBackup => 'Firefox accounts and backup';

  @override
  String get nyxAddConfig => 'Add config';

  @override
  String get nyxAddConfigHint =>
      'Paste a subscription link, or one or more config links (vless, vmess, trojan, ss, hysteria2, tuic), one per line.';

  @override
  String get nyxAddConfigTitle => 'Add configs';

  @override
  String get nyxAdvanced => 'All network settings';

  @override
  String get nyxAdvancedHint =>
      'WARP, relay, TLS fragment, upstream proxy, and more';

  @override
  String nyxAllConfigs(int count) {
    return 'All $count configs';
  }

  @override
  String get nyxAllow => 'Allow';

  @override
  String get nyxAllowed => 'Allowed';

  @override
  String get nyxAnimatedBackground => 'Animated background';

  @override
  String get nyxAutoConnect => 'Auto-connect on start';

  @override
  String get nyxAutoSwitch => 'Auto-switch before full';

  @override
  String get nyxBeforeYouStart => 'Before you start';

  @override
  String get nyxBlurStrength => 'Blur strength';

  @override
  String nyxCacheCleared(String size) {
    return 'Cache cleared ($size)';
  }

  @override
  String get nyxClassicDashboard => 'Classic dashboard';

  @override
  String get nyxClearCache => 'Clear cache';

  @override
  String get nyxConfigs => 'Configs';

  @override
  String nyxConfigsAdded(int count) {
    return '$count configs added';
  }

  @override
  String nyxConfigsCount(int count) {
    return 'Configs ($count)';
  }

  @override
  String get nyxConfigsEmpty =>
      'No configs yet. Add a subscription link or paste config links.';

  @override
  String get nyxConnecting => 'Connecting…';

  @override
  String get nyxCore => 'Core';

  @override
  String get nyxCoreValue => 'Firefox · sing-box soon';

  @override
  String get nyxCreateFirefoxAccount => 'Create Firefox Account';

  @override
  String get nyxCredits =>
      'Created & designed by Ramin. Based on an open-source GPL-3.0 VPN client. Free software under the GNU GPL-3.0: the source stays open.';

  @override
  String get nyxCustomColor => 'Custom color';

  @override
  String get nyxCustomDns => 'Custom DNS';

  @override
  String get nyxData => 'Data';

  @override
  String get nyxDelete => 'Delete';

  @override
  String get nyxEdgeConfirm => 'I\'ve added NyxonFX to the Edge panel';

  @override
  String get nyxEdgeNeeded =>
      'Add NyxonFX to the Edge panel and confirm it to continue.';

  @override
  String get nyxEdgeNotOpened =>
      'Couldn\'t open the settings. Open Settings › Display › Edge panels yourself.';

  @override
  String get nyxEdgeOpen => 'Open Edge panel settings';

  @override
  String get nyxEdgeOpenedDisplay =>
      'Display settings opened: tap Edge panels.';

  @override
  String get nyxEdgeOpenedSettings =>
      'Settings opened: go to Display › Edge panels.';

  @override
  String get nyxEdgePanel => 'Edge panel';

  @override
  String get nyxEdgePanelShortcut => 'Edge panel shortcut';

  @override
  String get nyxEdgeStep1 =>
      'Turn on Edge panels and open the Apps panel\'s Edit.';

  @override
  String get nyxEdgeStep2 =>
      'Find NyxonFX in the list and drag it into the panel.';

  @override
  String get nyxEdgeStep3 => 'Come back here and confirm below.';

  @override
  String get nyxEdgeTitle => 'Add NyxonFX to Samsung Edge panel';

  @override
  String get nyxEmail => 'Email';

  @override
  String get nyxEngineMissingText =>
      'Connecting through public configs works in the Android app. On this device your configs are saved and can be pinged; use Firefox 50GB to connect.';

  @override
  String get nyxEngineMissingTitle => 'Android only';

  @override
  String get nyxEngineNote =>
      'Public configs are run by unknown third parties: don\'t use them for anything private. On Android, a ping is a real test through the config (sing-box).';

  @override
  String get nyxExportConfigs => 'Export configs (copy)';

  @override
  String nyxExported(int count) {
    return '$count config links copied';
  }

  @override
  String get nyxFaq => 'FAQ';

  @override
  String get nyxFaq50A =>
      'Each free Firefox (Mozilla) account comes with a monthly data allowance. Sign in with one or more accounts; NyxonFX uses one and switches to the next before it runs out.';

  @override
  String get nyxFaq50Q => 'How does the 50 GB plan work?';

  @override
  String get nyxFaqConfigsA =>
      'Open Configs, tap Add config, and paste a subscription link or config links. Test pings and pick one.';

  @override
  String get nyxFaqConfigsQ => 'How do I add configs?';

  @override
  String get nyxFaqProblemsA =>
      'Try another location or config, turn on WARP in All network settings, and send us your logs (Settings › Logs) on Telegram.';

  @override
  String get nyxFaqProblemsQ => 'Connection problems';

  @override
  String get nyxFirefox50 => 'Foxy Fast';

  @override
  String nyxFreePlan(String limit) {
    return 'Free $limit plan';
  }

  @override
  String get nyxGlass => 'Glass';

  @override
  String get nyxGlassOpacity => 'Glass opacity';

  @override
  String get nyxIconFollowsTheme => 'The app icon follows the theme.';

  @override
  String nyxIconNearest(String preset) {
    return 'The app icon uses the nearest preset: $preset.';
  }

  @override
  String get nyxImport => 'Import';

  @override
  String get nyxImportConfigs => 'Import configs';

  @override
  String get nyxKillSwitch => 'Kill switch (Always-on VPN)';

  @override
  String get nyxKillSwitchHint =>
      'In Android\'s VPN settings, turn on Always-on VPN and Block connections without VPN for NyxonFX.';

  @override
  String nyxLeft(String size) {
    return '$size left';
  }

  @override
  String nyxMs(int ms) {
    return '$ms ms';
  }

  @override
  String get nyxNoConfigYet => 'No config chosen';

  @override
  String get nyxNoFirefoxAccount =>
      'No Firefox account yet. Create one or sign in below.';

  @override
  String get nyxNotConnected => 'Not connected';

  @override
  String get nyxNothingImported => 'No new configs found';

  @override
  String get nyxNotifications => 'Notifications';

  @override
  String get nyxOpensInAppBrowser =>
      'Opens Mozilla\'s page in the in-app browser';

  @override
  String get nyxPaste => 'Paste';

  @override
  String get nyxPermBackground => 'Run in background';

  @override
  String get nyxPermNotifications => 'Notifications';

  @override
  String get nyxPermVpn => 'VPN connection';

  @override
  String get nyxPermissions => 'Permissions';

  @override
  String get nyxPingFailed => 'timeout';

  @override
  String get nyxPresetCyberCyan => 'Cyber Cyan';

  @override
  String get nyxPresetHotMagenta => 'Hot Magenta';

  @override
  String get nyxPresetIceBlue => 'Ice Blue';

  @override
  String get nyxPresetNeonViolet => 'Neon Violet';

  @override
  String get nyxPresetSolarGold => 'Solar Gold';

  @override
  String get nyxPresetToxicGreen => 'Toxic Green';

  @override
  String get nyxPublicConfigs => 'Public Configs';

  @override
  String get nyxQuickTile => 'Quick Settings tile';

  @override
  String get nyxQuickTileHint =>
      'Turn NyxonFX on or off from the notification shade';

  @override
  String nyxRenewsInDays(int days) {
    return 'Renews in $days days';
  }

  @override
  String get nyxRequired => 'Required';

  @override
  String get nyxResponseTime => 'Response time: within 24 hours';

  @override
  String get nyxRule1 => 'No illegal use';

  @override
  String get nyxRule2 => 'No data logging by NyxonFX';

  @override
  String get nyxRule3 => 'Fair use of free traffic';

  @override
  String get nyxRule4 => 'Unofficial app, not affiliated with Mozilla';

  @override
  String get nyxSeeAll => 'See all';

  @override
  String get nyxSignIn => 'Sign in';

  @override
  String get nyxSignUpHint =>
      'Enter a new email address to create your free Firefox account, then follow Mozilla\'s steps. NyxonFX activates it when you\'re signed in.';

  @override
  String get nyxSourceCode => 'Source code';

  @override
  String get nyxSpeedInNotification => 'Speed in notification';

  @override
  String get nyxSplitTunnel => 'Per-app proxy (split tunnel)';

  @override
  String nyxSubscriptionFailed(String error) {
    return 'Couldn\'t update: $error';
  }

  @override
  String nyxSubscriptionUpdated(int count) {
    return 'Subscription updated: $count new';
  }

  @override
  String get nyxSubscriptions => 'Subscriptions';

  @override
  String get nyxSupport => 'Support';

  @override
  String get nyxTelegram => 'Telegram';

  @override
  String get nyxTermsTitle => 'Terms & Rules';

  @override
  String get nyxTestAllPings => 'Test all pings';

  @override
  String get nyxThemes => 'Themes & Colors';

  @override
  String get nyxTileHint =>
      'Pull down the notification shade, tap the pencil, and drag the NyxonFX tile in.';

  @override
  String get nyxUnofficial =>
      'Unofficial client. Not affiliated with or endorsed by Mozilla.';

  @override
  String get nyxUpdateSubscription => 'Update subscription';

  @override
  String nyxUpdatedAgo(String ago) {
    return 'Updated $ago';
  }

  @override
  String nyxUsedOf(String limit) {
    return 'used of $limit';
  }

  @override
  String get nyxCreatedBy => 'Created & designed by Ramin';

  @override
  String nyxVersionLine(String version) {
    return 'NyxonFX $version';
  }

  @override
  String get nyxFreeSources => 'Free VPN sources';

  @override
  String get nyxStageWorks => 'Works';

  @override
  String get nyxStageImport => 'Import works · tunnel soon';

  @override
  String get nyxStageSoon => 'Coming soon';

  @override
  String get nyxProvFirefox => 'Free 50 GB with Firefox accounts';

  @override
  String get nyxProvPublic => 'Subscriptions and vless/vmess/trojan links';

  @override
  String get nyxProvProton => 'Free plan: sign up, then import its config';

  @override
  String get nyxProvWireGuard => 'Import a .conf file or paste it';

  @override
  String get nyxProtonSteps =>
      '1. Create a free Proton VPN account in the in-app browser.\n2. On Proton\'s Downloads page, create a WireGuard configuration for a free server and download it.\n3. Import the file here and connect from the Proton home.';

  @override
  String get nyxProtonSignUp => 'Create free account';

  @override
  String get nyxProtonDownloads => 'Open Proton downloads';

  @override
  String get nyxImportProfile => 'Import WireGuard';

  @override
  String get nyxImportProfileHint =>
      'Choose a WireGuard .conf file, or paste its text.';

  @override
  String get nyxChooseFile => 'Choose file';

  @override
  String get nyxProfileInvalid => 'That isn\'t a WireGuard profile';

  @override
  String nyxProfileAdded(String name) {
    return 'Added $name';
  }

  @override
  String get nyxProfiles => 'WireGuard profiles';

  @override
  String get nyxTunnelSoon => 'tunnel soon';

  @override
  String get nyxVipTitle => 'Unlock the VIP config';

  @override
  String get nyxVipText =>
      'The fastest config is VIP. Support NyxonFX with a star on GitHub, then enter your GitHub username to unlock it.';

  @override
  String get nyxVipStar => 'Star NyxonFX on GitHub';

  @override
  String get nyxVipUsername => 'GitHub username';

  @override
  String get nyxVipVerify => 'Verify';

  @override
  String get nyxVipChecking => 'Checking…';

  @override
  String get nyxVipUnlocked => 'Thank you! VIP unlocked.';

  @override
  String get nyxVipNotStarred =>
      'No star from this user yet. Star the project, then try again.';

  @override
  String get nyxVipRateLimited =>
      'GitHub is busy right now. Try again in a few minutes.';

  @override
  String get nyxVipOffline =>
      'Couldn\'t reach GitHub. Check the connection and try again.';

  @override
  String get nyxVipInvalidName => 'Enter a valid GitHub username';

  @override
  String get nyxOff => 'Off';

  @override
  String nyxEveryMinutes(int minutes) {
    return 'Every $minutes min';
  }

  @override
  String get nyxCleanIp => 'Clean IP scanner';

  @override
  String get nyxCleanIpHint =>
      'Scans Cloudflare\'s addresses for the quickest connection on port 443 from your network. Use one as the server address of a config that runs behind Cloudflare (keeps its SNI/Host).';

  @override
  String get nyxStartScan => 'Start scan';

  @override
  String get nyxStop => 'Stop';

  @override
  String get nyxCopy => 'Copy';

  @override
  String get nyxCopied => 'Copied';

  @override
  String get nyxApplyToConfig => 'Use in the chosen config';

  @override
  String nyxIpApplied(String name) {
    return 'Server address of $name changed';
  }

  @override
  String get nyxIpNotApplied =>
      'Choose a VLESS, VMess, Trojan, Hysteria2 or TUIC config first';

  @override
  String get nyxPingTest => 'Ping test';

  @override
  String get nyxTestUrl => 'Test URL';

  @override
  String get nyxTestUrlHint =>
      'For the real-delay test once public configs connect; today\'s ping is a TCP connect to the server.';

  @override
  String get nyxTimeoutMs => 'Timeout (ms)';

  @override
  String get nyxAutoUpdate => 'Auto-update subscriptions';

  @override
  String get nyxAutoUpdateHint =>
      'Runs while NyxonFX is open or its VPN is running; Android may pause it when the app is closed.';

  @override
  String get nyxAntiDpi => 'Anti-DPI (TLS fragment)';

  @override
  String get nyxIpv6 => 'IPv6';

  @override
  String get nyxIpv6Hint => 'IP version, in the connection settings';

  @override
  String get nyxReconnect => 'Reconnect on network change';

  @override
  String get nyxAutomatic => 'Automatic';

  @override
  String get nyxBattery => 'Battery optimization exemption';

  @override
  String get nyxTools => 'Tools';

  @override
  String get nyxConnectionType => 'Connection type';

  @override
  String get nyxTypeVpn => 'VPN (whole device)';

  @override
  String get nyxTypeVpnHint =>
      'Every app goes through NyxonFX, except bypassed apps';

  @override
  String get nyxTypePerApp => 'Per-app';

  @override
  String get nyxTypePerAppHint => 'Only the apps you choose use the VPN';

  @override
  String get nyxTypeProxy => 'Proxy only';

  @override
  String get nyxTypeProxyHint => 'No VPN: apps set to the local proxy use it';

  @override
  String get nyxBypassIran => 'Bypass Iran';

  @override
  String get nyxBypassIranHint =>
      'Iranian sites and apps go directly, so they keep working while connected';

  @override
  String nyxIranOn(int count) {
    return 'Bypass Iran is on · $count apps added to the bypass list';
  }

  @override
  String get nyxBackup => 'Back up NyxonFX settings & configs';

  @override
  String get nyxBackupCopied =>
      'Backup copied as text. Keep it somewhere safe.';

  @override
  String get nyxRestore => 'Restore from backup';

  @override
  String get nyxRestoreHint => 'Paste the backup text';

  @override
  String get nyxRestored => 'Restored';

  @override
  String get nyxRestoreInvalid => 'That isn\'t a NyxonFX backup';

  @override
  String get nyxStyles => 'Styles';

  @override
  String get nyxStyleMidnightTeal => 'Midnight Teal Glass';

  @override
  String get nyxStyleNeon3d => '3D Neon';

  @override
  String get nyxStyleAurora => 'Aurora';

  @override
  String get nyxStyleObsidian => 'Obsidian Neon';

  @override
  String get nyxStyleEclipse => 'Eclipse';

  @override
  String get nyxColorPalettes => 'Color palettes';

  @override
  String get nyxNeonPresets => 'Neon presets';

  @override
  String get nyxCuratedPalettes => 'Curated palettes';

  @override
  String get nyxPaletteMidnightTeal => 'Midnight Teal';

  @override
  String get nyxPaletteAuroraViolet => 'Aurora Violet';

  @override
  String get nyxPaletteObsidianMagenta => 'Obsidian Pink';

  @override
  String get nyxPaletteLimeVolt => 'Lime Volt';

  @override
  String get nyxPaletteEclipseGold => 'Eclipse Gold';

  @override
  String get nyxPaletteSunsetCoral => 'Sunset Coral';

  @override
  String get nyxPaletteCrimsonPulse => 'Crimson Pulse';

  @override
  String get nyxPaletteOceanBlue => 'Ocean Blue';

  @override
  String get nyxPaletteArcticFrost => 'Arctic Frost';

  @override
  String get nyxDisplay => 'Display';

  @override
  String get nyxAmoled => 'AMOLED black';

  @override
  String get nyxAmoledHint =>
      'Pure black backgrounds and darker glass; saves battery on OLED screens.';

  @override
  String get nyxDynamicColor => 'Dynamic color';

  @override
  String get nyxDynamicColorHint =>
      'Takes the accent from your wallpaper (Material You).';

  @override
  String get nyxPreview => 'Live preview';

  @override
  String get nyxPreviewProtected => 'Protected';

  @override
  String get nyxSplashBy => 'by Ramin';

  @override
  String get nyxSecConnection => 'Connection';

  @override
  String get nyxSecSecurity => 'Security & privacy';

  @override
  String get nyxSecNetwork => 'Network & DNS';

  @override
  String get nyxSecAntiFilter => 'Anti-filter';

  @override
  String get nyxSecServers => 'Servers & configs';

  @override
  String get nyxSecAppearance => 'Appearance';

  @override
  String get nyxSecTools => 'Tools & diagnostics';

  @override
  String get nyxSecData => 'Backup & data';

  @override
  String get nyxSecAbout => 'About & support';

  @override
  String nyxSecCount(int count) {
    return '$count items';
  }

  @override
  String get nyxAccountNoticeTitle => 'Before you sign in';

  @override
  String get nyxAccountNoticeBody =>
      'NyxonFX is an unofficial client: it is not made or endorsed by Mozilla. Using a Firefox account through it may go against Mozilla\'s terms, and Mozilla could limit or ban the account. Use an account you can afford to lose. Your password is used only to sign in with Mozilla, and the account\'s tokens stay on this device.';

  @override
  String get nyxAccountNoticeAgree => 'I understand, continue';

  @override
  String get nyxAccountNotice => 'Account notice';

  @override
  String get nyxDoctor => 'Connection Doctor';

  @override
  String get nyxDoctorHint =>
      'One tap tests DNS, TCP, TLS, UDP, your relay and the tunnel, then explains what is wrong';

  @override
  String get nyxDoctorRun => 'Run the test';

  @override
  String get nyxDoctorRunning => 'Testing…';

  @override
  String get nyxDoctorDns => 'DNS (finding addresses)';

  @override
  String get nyxDoctorTcp => 'TCP to Mozilla';

  @override
  String get nyxDoctorTls => 'TLS handshake';

  @override
  String get nyxDoctorUdp => 'UDP (used by HTTP/3)';

  @override
  String get nyxDoctorRelay => 'Your relay';

  @override
  String get nyxDoctorTunnel => 'Through the tunnel';

  @override
  String get nyxDoctorNoRelay => 'No relay set';

  @override
  String get nyxDoctorNotConnected => 'Not connected';

  @override
  String get nyxDoctorVerdict => 'What it means';

  @override
  String get nyxCauseOffline =>
      'Your internet isn\'t reaching anything. Check Wi-Fi or mobile data and airplane mode, or try another network.';

  @override
  String get nyxCauseDns =>
      'Addresses can\'t be found: DNS is blocked or broken on this network. Set a DNS over HTTPS server.';

  @override
  String get nyxCauseTcp =>
      'Mozilla\'s servers can\'t be reached; this network is probably filtering them. Try WARP or a relay.';

  @override
  String get nyxCauseTls =>
      'The connection opens but the secure handshake is cut: deep packet inspection (DPI). Turn on TLS fragmentation (Anti-DPI).';

  @override
  String get nyxCauseUdp =>
      'UDP is blocked on this network, so HTTP/3 can\'t work. The app falls back to HTTP/2 by itself; nothing to do.';

  @override
  String get nyxCauseRelay =>
      'Your relay isn\'t answering. Check its address or turn it off.';

  @override
  String get nyxCauseTunnel =>
      'The network is fine but the tunnel test failed: the account may be out of data or signed out. Check Accounts or choose another server.';

  @override
  String get nyxCauseOk =>
      'Everything passed. If a site still doesn\'t open, the site itself may be down or blocking VPNs.';

  @override
  String get nyxDoctorFix => 'Fix it';

  @override
  String nyxDoctorExit(String ip) {
    return 'Exit address: $ip';
  }

  @override
  String get nyxDoctorIpv6Note =>
      'IPv6 is routed into the tunnel as well, so it can\'t leak around it. The app itself stays outside the tunnel, so these tests see your own network.';

  @override
  String get nyxErrorReport => 'Error report';

  @override
  String get nyxErrorReportHint =>
      'A cleaned log for support: emails, addresses and keys removed';

  @override
  String get nyxErrorReportConsent =>
      'Review it below. Nothing leaves your phone unless you copy, save or email it yourself.';

  @override
  String get nyxReportCopy => 'Copy';

  @override
  String get nyxReportSave => 'Save';

  @override
  String get nyxReportEmail => 'Email support';

  @override
  String get nyxReportCopied => 'Report copied';

  @override
  String get nyxReportEmailHint =>
      'The report is copied: paste it into the email.';

  @override
  String get nyxReportSendTo => 'Send the report to support';

  @override
  String nyxReportTelegram(String id) {
    return 'Telegram: $id';
  }

  @override
  String nyxReportGmail(String address) {
    return 'Gmail: $address';
  }

  @override
  String get nyxTrust => 'Trust & privacy';

  @override
  String get nyxTrustHint =>
      'Privacy, where your data goes, file hashes, reporting a vulnerability';

  @override
  String get nyxTrustPrivacyTitle => 'Privacy';

  @override
  String get nyxTrustPrivacy =>
      'NyxonFX has no servers of its own, no analytics and no ads. Accounts, settings and logs stay on this device; nothing is sent to the developer.';

  @override
  String get nyxTrustPathTitle => 'Where your data goes';

  @override
  String get nyxTrustPath =>
      'Firefox 50GB: your apps → this phone\'s VPN → Mozilla\'s VPN servers → the internet. Signing in talks to accounts.firefox.com. With WARP on, some connections go through Cloudflare instead. A relay, if you set one, carries only sign-in and API requests, never your traffic. Updates and routing lists come from GitHub.';

  @override
  String get nyxTrustHashesTitle => 'Check the files';

  @override
  String get nyxTrustHashes =>
      'Each release lists the SHA-256 of every file in SHA256SUMS.txt. Compare it with the APK before installing. The code is open (GPL-3.0) and the APKs are built from it by GitHub Actions.';

  @override
  String get nyxTrustVulnTitle => 'Report a vulnerability';

  @override
  String get nyxTrustVuln =>
      'Found a security problem? Email nyxonfx@gmail.com with the subject \"Security\" instead of opening a public issue, so it can be fixed before it is shared.';

  @override
  String get nyxTrustReleases => 'Releases';

  @override
  String get nyxTrustSource => 'Source code';

  @override
  String get nyxStatDown => 'Down';

  @override
  String get nyxStatUp => 'Up';

  @override
  String get nyxStatPing => 'Ping';

  @override
  String nyxStageIp(String ip) {
    return 'IP $ip';
  }

  @override
  String get nyxRemoteUpdate => 'A new version is ready';

  @override
  String get nyxRemoteMaintenance => 'Maintenance notice';

  @override
  String get nyxRemoteNews => 'News';

  @override
  String get nyxRemoteLater => 'Later';

  @override
  String get nyxRemoteDownload => 'Download';

  @override
  String get nyxRemoteOpen => 'Open';

  @override
  String get nyxAppIcon => 'App icon';

  @override
  String get nyxAppIconAuto => 'Auto (follows the theme)';

  @override
  String get nyxAppIconHint =>
      'Some launchers take a few seconds to show the new icon, and may move it on the home screen.';

  @override
  String get nyxIconTeal => 'Midnight Teal';

  @override
  String get nyxIconObsidian => 'Obsidian Black';

  @override
  String get nyxSubStartup => 'Start & reconnect';

  @override
  String get nyxSubMode => 'How traffic goes';

  @override
  String get nyxSubProtection => 'Protection';

  @override
  String get nyxSubTransparency => 'Transparency';

  @override
  String get nyxSubDnsIp => 'DNS & IP';

  @override
  String get nyxSubRoutingTun => 'Routing & tunnel';

  @override
  String get nyxSubBypass => 'Bypass';

  @override
  String get nyxSubScanners => 'Scanners';

  @override
  String get nyxSubLook => 'Look';

  @override
  String get nyxSubShortcuts => 'Shortcuts & notifications';

  @override
  String get nyxSubDiagnostics => 'Diagnostics';

  @override
  String get nyxSubMaintenance => 'Maintenance';

  @override
  String get nyxSubBackup => 'Backup';

  @override
  String get nyxSubReset => 'Reset';

  @override
  String get nyxPublicConnected => 'Connected';

  @override
  String get nyxPublicAuto => 'Fastest server (auto)';

  @override
  String get nyxPublicAutoHint =>
      'Picks a working public server and switches when it slows down.';

  @override
  String get nyxPublicServers => 'Public servers';

  @override
  String nyxPublicServersCount(int count, int countries) {
    return '$count tested servers in $countries countries';
  }

  @override
  String get nyxPublicRefresh => 'Find servers';

  @override
  String get nyxPublicRefreshing => 'Finding and testing servers…';

  @override
  String get nyxPublicNoPool =>
      'No tested servers yet. Tap Find servers; it takes a minute or two.';

  @override
  String get nyxPublicNotice =>
      'Public servers are run by unknown third parties, who can see where your traffic goes. Don\'t use them for banking or anything private.';

  @override
  String nyxPublicStartFailed(String error) {
    return 'Couldn\'t connect: $error';
  }

  @override
  String get nyxPublicVpnDenied => 'Android didn\'t allow the VPN.';

  @override
  String get nyxPublicEngine => 'Public configs engine';

  @override
  String get nyxPublicAutoSwitch => 'Switch when slow';

  @override
  String get nyxPublicAutoSwitchHint =>
      'Checks the server every 30 seconds and moves to another one, from the same country first, when it\'s slow or fails.';

  @override
  String get nyxPublicMaxDelay => 'Slow above (ms)';

  @override
  String get nyxPublicCheckEvery => 'Check every (seconds)';

  @override
  String get nyxPublicRefreshEvery => 'Find servers again every (minutes)';

  @override
  String get nyxPublicCountry => 'Preferred country';

  @override
  String get nyxPublicCountryAny => 'Fastest anywhere';

  @override
  String get nyxPublicCountryHint =>
      'A two-letter code, such as DE; empty for any country.';

  @override
  String get nyxPublicTestUrl => 'Test URL';

  @override
  String get nyxSubServers => 'Servers';

  @override
  String get nyxSubConfigs => 'Configs & subscriptions';

  @override
  String get nyxSignedIn => 'Signed in';

  @override
  String get nyxDataSaver => 'Data Saver';

  @override
  String get nyxDataSaverHint =>
      'Iranian sites and apps skip the VPN (public configs), so they use domestic data. Off by default.';

  @override
  String get nyxDataSaverHeavy => 'Also bypass heavy background apps';

  @override
  String get nyxDataSaverHeavyHint =>
      'Play Store updates and photo backup go around the VPN. Applies the next time you connect.';

  @override
  String get nyxDataSaverOn => 'Data Saver on';

  @override
  String get nyxDataSaverOff => 'Data Saver off';

  @override
  String get nyxDataSaverReset => 'Reset usage counters';

  @override
  String get nyxDataSaverResetDone => 'Usage counters reset';

  @override
  String get nyxFrontHop => 'Firefox: how to reach Mozilla';

  @override
  String get nyxFrontHopHint =>
      'The path Firefox 50GB mode uses to reach Mozilla. Applies the next time Firefox mode starts.';

  @override
  String get nyxFrontHopRestart =>
      'Saved. Turn Firefox mode off and on to apply it.';

  @override
  String get nyxFrontHopSaved =>
      'Saved. It applies the next time Firefox mode starts.';

  @override
  String get nyxHopAuto => 'Auto';

  @override
  String get nyxHopRelay => 'Relay (default)';

  @override
  String get nyxHopWarp => 'WARP';

  @override
  String get nyxHopPublic => 'Public config';

  @override
  String get nyxHopAutoHint =>
      'For now the same as Relay: direct first, then the engine\'s own WARP fallback.';

  @override
  String get nyxHopRelayHint => 'The engine as it is. Nothing changes.';

  @override
  String get nyxHopWarpHint =>
      'Through Cloudflare WARP from the start. WARP may still look Iranian to Mozilla.';

  @override
  String get nyxHopPublicHint =>
      'Through the best public config in the pool. The reliable path; refresh the pool first.';

  @override
  String get nyxUsageMonth => 'This month\'s data';

  @override
  String get nyxUsageDomestic => 'Domestic';

  @override
  String get nyxUsageInternational => 'International';

  @override
  String get nyxUsageSaved => 'Saved ≈';

  @override
  String get nyxUsageCaveat =>
      'An estimate: your operator decides what it bills as domestic. Irancell bills everything as international while a VPN is on.';

  @override
  String get nyxSignupGuide => 'Sign-up guide';

  @override
  String get nyxSignupDirect =>
      'No public config is ready, so this page opens directly and may be filtered. Connect first, or refresh the public pool.';

  @override
  String get nyxGuideNoAutofill =>
      'You fill every form yourself. NyxonFX never fills or creates accounts for you.';

  @override
  String get nyxGuideMozilla1 => 'Turn NyxonFX on first.';

  @override
  String get nyxGuideMozilla2 => 'Open the sign-up page here.';

  @override
  String get nyxGuideMozilla3 => 'Use a real email you can open (Gmail).';

  @override
  String get nyxGuideMozilla4 => 'Enter the code Mozilla emails you.';

  @override
  String get nyxGuideMozilla5 => 'Add the account in Accounts.';

  @override
  String get nyxGuideProton1 => 'Connect first (any mode).';

  @override
  String get nyxGuideProton2 => 'Open account.proton.me/signup.';

  @override
  String get nyxGuideProton3 => 'Pick the Free plan.';

  @override
  String get nyxGuideProton4 => 'Verify with the code sent to your email.';

  @override
  String get nyxGuideProton5 => 'Downloads › WireGuard: download a config.';

  @override
  String get nyxGuideProton6 => 'Import the .conf file here.';

  @override
  String get nyxWgImport => 'Import a WireGuard file (.conf)';

  @override
  String get nyxWgNoFile => 'No WireGuard file yet';

  @override
  String get nyxWgNotInBuild =>
      'This build cannot run WireGuard yet; the file is kept for when it can.';

  @override
  String get nyxWgOpensInApp =>
      'Sign-up pages open in the in-app browser, through a working config.';

  @override
  String get nyxWgSignUp => 'Sign up';

  @override
  String get nyxWgGetConfig => 'Config';

  @override
  String get nyxAllSettings => 'All settings';

  @override
  String get nyxRailDoctor => 'Doctor';

  @override
  String get nyxRailShare => 'Share';

  @override
  String get nyxRailAuto => 'Auto select';

  @override
  String get nyxRailProtocol => 'Protocol';

  @override
  String get nyxRailTheme => 'Theme';

  @override
  String get nyxGroupConnection => 'Connection';

  @override
  String get nyxGroupApp => 'App';

  @override
  String get nyxGroupData => 'Data';

  @override
  String get nyxAutoSwitchFull => 'Auto-switch when full';

  @override
  String get nyxTrademarks =>
      'The NyxonFX name, logo and artwork are trademarks, not GPL (TRADEMARKS.md)';

  @override
  String get nyxIconNX => 'NX Shield (main)';

  @override
  String get nyxFullEffects => 'Full effects';

  @override
  String get nyxFullEffectsHint =>
      'Live glass blur and moving backgrounds. Heavier on the phone; off is the light, fast look.';

  @override
  String get nyxEffectsOnlyFull =>
      'Blur and the moving background apply with Full effects on.';

  @override
  String get nyxSecAdvanced => 'Advanced';

  @override
  String get nyxNoVpnSignup =>
      'Sign up / sign in to Firefox, no other VPN needed';

  @override
  String get nyxNoVpnSignupHint =>
      'Mozilla\'s page opens through a free public config inside the app. You type everything yourself.';

  @override
  String get nyxPublicPathStarting =>
      'Opening a path to Mozilla through a public config…';

  @override
  String get nyxPublicPathFinding =>
      'Finding a working public config (up to two minutes)…';

  @override
  String get nyxPublicPathOn => 'Through a public config: no other VPN needed.';

  @override
  String get nyxPublicPathFailed =>
      'No public config answered, so Mozilla\'s page opens directly (with TLS fragmentation).';

  @override
  String get nyxSecRouting => 'Routing';

  @override
  String get nyxReconnectHint =>
      'Always on: when Wi-Fi or mobile data changes, the VPN reconnects by itself';

  @override
  String get nyxIranDirect => 'Iranian sites & apps direct';

  @override
  String get nyxIranDirectHint =>
      'Iranian sites and apps skip the VPN in both modes, so they stay fast and use domestic data';

  @override
  String get nyxSecureDns => 'Secure DNS';

  @override
  String get nyxSecureDnsHint => 'DNS over HTTPS and the servers the VPN asks';

  @override
  String get nyxDiagnose => 'Diagnose';

  @override
  String get nyxDiagnoseHint =>
      'One tap: network, tunnel and server checks, the ping test and an error report';

  @override
  String get nyxDiagnosePublic => 'Public config (delay through it)';

  @override
  String get nyxBackupRestore => 'Backup & Restore';

  @override
  String get nyxBackupRestoreHint =>
      'Settings, configs, subscriptions and Firefox accounts';

  @override
  String get nyxSubscriptionBackup => 'Copy subscription links';

  @override
  String nyxSubscriptionsCopied(int count) {
    return '$count subscription links copied';
  }

  @override
  String get nyxShortcuts => 'Shortcuts';

  @override
  String get nyxShortcutsHint =>
      'Quick Settings tile, home-screen widget and Edge panel';

  @override
  String get nyxHomeWidget => 'Home-screen widget';

  @override
  String get nyxHomeWidgetHint =>
      'The VPN\'s state and one-tap connect on your home screen';

  @override
  String get nyxHomeWidgetManual =>
      'Long-press your home screen, tap Widgets and drag NyxonFX in.';

  @override
  String get nyxIpVersion => 'IPv4 / IPv6 & core';

  @override
  String get nyxIpVersionHint =>
      'The IP version and the core\'s connection settings';

  @override
  String get nyxNetworkDashboard => 'Network settings & classic dashboard';

  @override
  String get nyxNetworkDashboardHint =>
      'Classic dashboard, Firefox servers, relay, upstream proxy and every network setting';

  @override
  String get nyxServiceTest => 'Test';

  @override
  String get nyxServiceTestTitle => 'Services through this server';

  @override
  String get nyxServiceBlocked => 'Blocked here';

  @override
  String get nyxServiceFail => 'Unreachable';

  @override
  String get nyxServiceTesting => 'Testing…';

  @override
  String get nyxServiceAgain => 'Test again';

  @override
  String get nyxServiceNoEngine =>
      'The service test runs through the public configs engine (Android).';

  @override
  String get nyxServiceNote =>
      'Blocked here: the service answered but refuses this server\'s country (HTTP 403 or a region page). Unreachable: no answer within 8 seconds.';

  @override
  String get nyxSmartActivate => 'Smart Activate';

  @override
  String get nyxSmartStepSaved => 'Testing your good configs…';

  @override
  String get nyxSmartStepPool => 'Picking the fastest public config…';

  @override
  String get nyxSmartStepFirefox => 'Connecting Firefox 50 GB…';

  @override
  String get nyxSmartStepMirrors => 'Fetching fresh configs through mirrors…';

  @override
  String get nyxSmartStepFragment => 'Firefox with TLS fragmentation…';

  @override
  String get nyxSmartStepSni => 'Firefox with SNI split…';

  @override
  String get nyxSmartStepRecord => 'Firefox with split TLS records…';

  @override
  String get nyxSmartDonePublic => 'Connected with the fastest public config';

  @override
  String get nyxSmartDoneFirefox => 'Connected with Firefox 50 GB';

  @override
  String get nyxSmartNone =>
      'Nothing connected. Turn on Iran emergency mode in Settings › Connection to try every anti-filter method.';

  @override
  String get nyxSmartNoneEmergency =>
      'Nothing connected, even with every anti-filter method. Try again later or on another network.';

  @override
  String get nyxRotateExit => 'Rotate exit';

  @override
  String get nyxRotateExitHint =>
      'While a public config is connected, moves to another fast one every few minutes. It changes the exit address only, not your device\'s fingerprint.';

  @override
  String get nyxEmergency => 'Iran emergency mode';

  @override
  String get nyxEmergencyHint =>
      'When nothing connects, Smart Activate tries in turn: fresh configs through mirrors, Firefox with TLS fragmentation, SNI split and split records, then public configs. The method that worked stays set.';

  @override
  String get nyxShareQr => 'Share as QR';

  @override
  String get nyxShareQrTooLong =>
      'This link is too long for a QR code; share or copy it instead.';

  @override
  String get nyxShareQrNote =>
      'Anyone with this link can use this public config. Scan it in NyxonFX or any v2ray client.';

  @override
  String get nyxShareLink => 'Share';

  @override
  String get nyxCopyLink => 'Copy link';

  @override
  String get nyxLinkCopied => 'Link copied';

  @override
  String get nyxConfigMenu => 'More';

  @override
  String get nyxUsage => 'Usage';

  @override
  String get nyxUsageHint =>
      'Data today, connected time and Firefox 50 GB left';

  @override
  String get nyxUsageToday => 'Data today';

  @override
  String get nyxUsageConnected => 'Connected for';

  @override
  String get nyxUsageNotConnected => 'Not connected';

  @override
  String get nyxUsageFirefoxLeft => 'Firefox left';

  @override
  String nyxUsageOf(String total) {
    return 'of $total';
  }

  @override
  String get nyxUsagePublicToday => 'Public configs today';

  @override
  String get nyxUsageFirefoxToday => 'Firefox 50 GB today';

  @override
  String get nyxUsageNote =>
      'Counted on this phone. Firefox left is the active account\'s own counter from Mozilla. A public config\'s connected time starts when the app first saw it connected.';

  @override
  String get nyxThemeTeal => 'NX Teal';

  @override
  String get nyxThemeGold => 'NX Gold';

  @override
  String get nyxThemeViolet => 'NX Violet';

  @override
  String get nyxThemeTealHint =>
      'Charcoal matte with electric teal. The default.';

  @override
  String get nyxThemeGoldHint => 'Graphite with warm gold.';

  @override
  String get nyxThemeVioletHint => 'Near black with violet and magenta.';

  @override
  String get nyxThemesHint =>
      'Six looks and your own, all light on the phone: matte cards, soft shadows, no live blur.';

  @override
  String get nyxSignupLoading => 'Loading the page through the proxy…';

  @override
  String get nyxSignupLoadFailedTitle => 'The page did not open';

  @override
  String get nyxSignupLoadFailedBody =>
      'This route may be filtered or slow. Try another config, or one of the official addresses below: they open through the same proxy.';

  @override
  String get nyxSignupNextConfig => 'Retry through another config';

  @override
  String get nyxSignupRetry => 'Try again';

  @override
  String get nyxSignupAltLinks => 'Other official addresses';

  @override
  String get nyxSignupSystemBrowser => 'Open in the phone\'s browser';

  @override
  String get nyxSignupFindingNext => 'Testing the next fastest config…';

  @override
  String get nyxSignupNextConfigOn => 'Now through another config.';

  @override
  String get nyxSignupNoOtherConfig =>
      'No other config answered; the page keeps its route.';

  @override
  String get nyxSignupFragment => 'Open with TLS fragmentation (no config)';

  @override
  String get nyxEmailAutoTitle => 'Automatic email creation';

  @override
  String get nyxEmailAutoCardHint =>
      'Can\'t reach the sign-up page, or don\'t know how to make an email? Support makes one for you.';

  @override
  String get nyxEmailAutoIntro =>
      'Hello, dear user. If you could not reach the site to sign up, or you don\'t know how to make an email address, fill in the request form and be a little patient: support will create the email and send it to you.';

  @override
  String get nyxEmailContinue => 'Continue';

  @override
  String get nyxEmailFormTitle => 'Email creation request form';

  @override
  String get nyxEmailForFirefox => 'For: an email for a Firefox account';

  @override
  String get nyxEmailForProton => 'For: a Proton account';

  @override
  String get nyxEmailTelegram => 'Telegram ID';

  @override
  String get nyxEmailRubika => 'Rubika ID';

  @override
  String get nyxEmailEmail => 'Email';

  @override
  String get nyxEmailEmailHint => 'Your current email, for support\'s answer';

  @override
  String get nyxEmailContactRule =>
      'Fill in Telegram or Rubika (at least one).';

  @override
  String get nyxEmailTelegramInvalid =>
      '5–32 letters, digits or _, starting with a letter';

  @override
  String get nyxEmailRubikaInvalid =>
      '3–32 letters, digits, _ or ., starting with a letter';

  @override
  String get nyxEmailEmailInvalid => 'Enter a valid email, like name@gmail.com';

  @override
  String get nyxEmailRequired => 'Required';

  @override
  String get nyxEmailNoPassword =>
      'Never send a password: support only needs your ID and email.';

  @override
  String get nyxPuzzleTitle => 'Security check';

  @override
  String get nyxPuzzleHint =>
      'Press and drag the missing letter into the glowing slot.';

  @override
  String get nyxPuzzleWrong =>
      'Not that one. The letters were shuffled; try again.';

  @override
  String get nyxPuzzleSolved => 'Verified';

  @override
  String get nyxPuzzleSlot => 'Empty slot in the word';

  @override
  String nyxPuzzleTile(String letter) {
    return 'Letter $letter, drag it to the slot';
  }

  @override
  String get nyxEmailSubmit => 'Send request';

  @override
  String get nyxEmailSending => 'Sending, through a config where needed…';

  @override
  String get nyxEmailSentTitle => 'Request sent';

  @override
  String get nyxEmailSentBody =>
      'Support will contact you soon via Telegram/Rubika.';

  @override
  String nyxEmailRequestId(String id) {
    return 'Request ID: $id';
  }

  @override
  String get nyxEmailFailedTitle => 'The request was not sent';

  @override
  String get nyxEmailFailNetwork =>
      'Support\'s server could not be reached, directly or through a config.';

  @override
  String get nyxEmailFailRate =>
      'Too many requests from this network. Please try again in an hour.';

  @override
  String nyxEmailFailRejected(String detail) {
    return 'Support\'s server did not accept the form ($detail).';
  }

  @override
  String get nyxEmailFailNotConfigured =>
      'Requests are not open in this version yet. Send it on Telegram instead.';

  @override
  String get nyxEmailViaTelegram =>
      'Copy the request and send it on Telegram @nyxonfx';

  @override
  String get nyxEmailCopied => 'Request copied. Paste it in the chat.';

  @override
  String get nyxEmailDone => 'Done';

  @override
  String get nyxCompatTitle => 'Compatibility test';

  @override
  String get nyxCompatMatrix => 'PLATFORM COMPATIBILITY MATRIX';

  @override
  String get nyxCompatButton => 'CONFIG TEST';

  @override
  String get nyxCompatOptimizedRoute => 'OPTIMIZED ROUTE';

  @override
  String get nyxCompatSuitableFor => 'SUITABLE FOR APP';

  @override
  String get nyxCompatNotRunYet => 'Not tested yet. Tap CONFIG TEST.';

  @override
  String nyxCompatVpnOn(String name) {
    return 'VPN connected · $name';
  }

  @override
  String get nyxCompatVpnOff => 'VPN off: routes are tested on their own';

  @override
  String nyxCompatLastTest(String when) {
    return 'Last test: $when';
  }

  @override
  String get nyxCompatNever => 'never';

  @override
  String get nyxCompatJustNow => 'just now';

  @override
  String nyxCompatMinutesAgo(int n) {
    return '$n min ago';
  }

  @override
  String nyxCompatHoursAgo(int n) {
    return '$n h ago';
  }

  @override
  String get nyxCompatStale =>
      'These results are old; access may have changed. Test again.';

  @override
  String get nyxCompatRetest => 'Test again';

  @override
  String get nyxCompatQuick => 'Quick';

  @override
  String get nyxCompatFull => 'Full';

  @override
  String get nyxCompatDisclaimer =>
      'Results are based on network access and the service\'s answer; they are not a lasting guarantee.';

  @override
  String get nyxCompatImportant => 'Important services';

  @override
  String get nyxCompatBestRoutes => 'Best route for each service';

  @override
  String get nyxCompatOk => 'Available';

  @override
  String get nyxCompatSlow => 'Slow or unstable';

  @override
  String get nyxCompatFailed => 'Failed';

  @override
  String get nyxCompatTesting => 'Testing';

  @override
  String get nyxCompatUntested => 'Not tested';

  @override
  String get nyxCompatUnknown => 'Unknown';

  @override
  String get nyxCompatGroupVideo => 'Video';

  @override
  String get nyxCompatGroupSearchAi => 'Search & AI';

  @override
  String get nyxCompatGroupMessengers => 'Messengers';

  @override
  String get nyxCompatGroupSocial => 'Social networks';

  @override
  String get nyxCompatGroupWork => 'Work & cloud tools';

  @override
  String get nyxCompatGroupStores => 'App stores & games';

  @override
  String get nyxCompatGroupNews => 'News & general sites';

  @override
  String get nyxCompatGroupCustom => 'Your services';

  @override
  String get nyxCompatStepChecking =>
      'Checking the connection and picking routes…';

  @override
  String nyxCompatStepRoute(int i, int n) {
    return 'Testing route $i of $n: DNS, destinations, latency…';
  }

  @override
  String get nyxCompatStepAlternate =>
      'Trying an alternate route for what failed…';

  @override
  String nyxCompatRouteN(int n) {
    return 'Route $n';
  }

  @override
  String get nyxCompatService => 'Service';

  @override
  String get nyxCompatSuggested => 'Suggested route';

  @override
  String get nyxCompatQuality => 'Quality';

  @override
  String get nyxCompatStable => 'Stable';

  @override
  String get nyxCompatUnstable => 'Unstable';

  @override
  String get nyxCompatLatency => 'Latency';

  @override
  String get nyxCompatTestedAt => 'Last test';

  @override
  String get nyxCompatConnect => 'Connect to this route';

  @override
  String get nyxCompatDetails => 'See details';

  @override
  String nyxCompatWhy(String why) {
    return 'Why this route: $why';
  }

  @override
  String nyxCompatWhyText(String state, int loss, String ms) {
    return '$state here, $loss% loss, $ms';
  }

  @override
  String get nyxCompatNoRoute => 'No route carried this service.';

  @override
  String nyxCompatMs(int ms) {
    return '$ms ms';
  }

  @override
  String get nyxCompatConfigId => 'Config name / ID';

  @override
  String get nyxCompatLoss => 'Packet loss';

  @override
  String get nyxCompatEncryption => 'Encryption';

  @override
  String get nyxCompatDestinations => 'Destinations tested';

  @override
  String nyxCompatLocalDns(String state) {
    return 'local DNS: $state';
  }

  @override
  String get nyxCompatDnsOk => 'ok';

  @override
  String get nyxCompatDnsPoisoned => 'filtered (block page)';

  @override
  String get nyxCompatDnsFail => 'no answer';

  @override
  String get nyxCompatRawConfig => 'Raw config (keep it private)';

  @override
  String get nyxCompatShowRaw => 'Show';

  @override
  String get nyxCompatCopyRaw => 'Copy';

  @override
  String get nyxCompatEncReality => 'TLS 1.3 with Reality';

  @override
  String get nyxCompatEncTls => 'TLS';

  @override
  String get nyxCompatEncQuic => 'QUIC (TLS 1.3)';

  @override
  String get nyxCompatEncWireGuard => 'WireGuard (Noise)';

  @override
  String nyxCompatEncShadowsocks(String method) {
    return 'Shadowsocks AEAD ($method)';
  }

  @override
  String get nyxCompatEncVmess => 'VMess\'s own encryption (no TLS)';

  @override
  String get nyxCompatEncNone => 'No encryption of its own';

  @override
  String get nyxCompatReasonTimeout => 'The service is slow to answer';

  @override
  String get nyxCompatReasonDns => 'The service\'s name could not be resolved';

  @override
  String get nyxCompatReasonTls => 'The secure connection failed';

  @override
  String get nyxCompatReasonRefused => 'The connection was refused or cut';

  @override
  String get nyxCompatReasonServer => 'The service answered with an error';

  @override
  String get nyxCompatReasonRegion =>
      'The service refuses this route\'s country';

  @override
  String get nyxCompatReasonRate =>
      'The service asked to slow down; could not judge';

  @override
  String get nyxCompatReasonNotCheckable =>
      'This service cannot be checked directly';

  @override
  String get nyxCompatReasonDest => 'The destination test could not run';

  @override
  String get nyxCompatReasonRoute => 'The route did not carry traffic';

  @override
  String get nyxCompatReasonSlow => 'It answered, but slowly';

  @override
  String get nyxCompatReasonPartial =>
      'Some of its destinations did not answer';

  @override
  String get nyxCompatReasonNoEngine =>
      'This build has no public-config engine';

  @override
  String get nyxCompatReasonNoRoutes =>
      'No public config to test yet; refresh the pool';

  @override
  String get nyxCompatHistory => 'Quality history';

  @override
  String get nyxCompatHistoryEmpty => 'The history fills as you test.';

  @override
  String get nyxCompatHistoryLegend =>
      'line: average latency · bars: services that answered';

  @override
  String get nyxCompat6h => '6 h';

  @override
  String get nyxCompat24h => '24 h';

  @override
  String get nyxCompat7d => '7 days';

  @override
  String get nyxCompatShare => 'Share report';

  @override
  String get nyxCompatShareHint =>
      'Only overall results and safe technical details; no config links or addresses.';

  @override
  String get nyxCompatEditServices => 'Edit services';

  @override
  String get nyxCompatAddService => 'Add a service';

  @override
  String get nyxCompatServiceName => 'Name';

  @override
  String get nyxCompatServiceUrl => 'Address (https://…)';

  @override
  String get nyxCompatServiceInvalid => 'Give a name and an https address.';

  @override
  String get nyxCompatLowData => 'Low-data mode';

  @override
  String get nyxCompatLowDataHint =>
      'Fewer destinations and routes: for weak internet and less battery.';

  @override
  String get nyxCompatAutoTest => 'Test automatically';

  @override
  String get nyxCompatAutoTestHint =>
      'Every 30 min while the app is open, and when the connection drops or slows.';

  @override
  String get nyxCompatAutoSwitch => 'Switch to a better route by itself';

  @override
  String get nyxCompatAutoSwitchHint =>
      'Off: a better route is offered and you confirm.';

  @override
  String get nyxCompatAnimations => 'Animations';

  @override
  String nyxCompatBetterRoute(String route) {
    return '$route is better for your services than the connected config.';
  }

  @override
  String get nyxCompatSwitch => 'Switch';

  @override
  String nyxCompatSwitched(String route) {
    return 'Moved to $route, the better route.';
  }

  @override
  String get nyxCompatSettings => 'Test settings';

  @override
  String get nyxCompatReportCopied => 'Report copied.';

  @override
  String get nyxIconHex => 'NX Hexagon';

  @override
  String get nyxIconNeon => 'NX Neon';

  @override
  String get nyxIconHalo => 'NX Halo';

  @override
  String get nyxIconSilver => 'NX Silver';

  @override
  String get nyxThemeLight => 'NX Light';

  @override
  String get nyxThemeLightHint =>
      'Off-white and light grey with dark text and a deep violet accent. Easy to read in daylight.';

  @override
  String get nyxThemeDark => 'NX Dark';

  @override
  String get nyxThemeDarkHint =>
      'True black and neutral cards with ice blue. Saves battery on OLED screens.';

  @override
  String get nyxThemeFireGold => 'NX Fire Gold';

  @override
  String get nyxThemeFireGoldHint =>
      'Black with fiery gold and a warm orange ember glow.';

  @override
  String get nyxThemeCustom => 'Custom';

  @override
  String get nyxThemeCustomHint =>
      'Your own: pick the color, light or dark, depth, corners and glow.';

  @override
  String get nyxCustomTheme => 'Custom theme';

  @override
  String get nyxCustomAccent => 'Accent color';

  @override
  String get nyxCustomMoreColors => 'More colors';

  @override
  String get nyxCustomDark => 'Dark';

  @override
  String get nyxCustomLight => 'Light';

  @override
  String get nyxCustomDepthDark => 'Background: soft charcoal to pure black';

  @override
  String get nyxCustomDepthLight => 'Background: soft grey to white';

  @override
  String get nyxCustomCards => 'Card opacity';

  @override
  String get nyxCustomCorners => 'Corner radius';

  @override
  String get nyxCustomGlow => 'Glow';

  @override
  String get nyxCustomReset => 'Reset custom theme';

  @override
  String nyxCustomAdjusted(String direction) {
    return 'The color was made a little $direction so icons and outlines stay readable (3:1).';
  }

  @override
  String get nyxCustomDarker => 'darker';

  @override
  String get nyxCustomLighter => 'lighter';

  @override
  String get nyxCustomPreviewTitle => 'Connected';

  @override
  String get nyxCustomPreviewBody => 'This is how text and cards look.';

  @override
  String get nyxCustomPreviewButton => 'Connect';

  @override
  String get nyxTextSize => 'Text size';

  @override
  String get nyxTextSizeHint =>
      'Bigger or smaller text across the app, on top of the phone\'s own setting.';

  @override
  String get nyxTextSizeReset => 'Default size';

  @override
  String get nyxPaletteGrid => 'Grid';

  @override
  String get nyxPaletteSpectrum => 'Spectrum';

  @override
  String get nyxPaletteSliders => 'Sliders';

  @override
  String get nyxPaletteHue => 'Hue';

  @override
  String get nyxPaletteSaturation => 'Saturation';

  @override
  String get nyxPaletteBrightness => 'Brightness';

  @override
  String get nyxPaletteUse => 'Use this color';

  @override
  String get nyxHeroExit => 'Exit';

  @override
  String get nyxHeroProtected => 'Protected';

  @override
  String get nyxHeroTapToConnect => 'Tap to connect';

  @override
  String get nyxEmergencyShort => 'Iran emergency';

  @override
  String get nyxHeroActive => 'Active';

  @override
  String get nyxHeroLocation => 'Location';

  @override
  String get nyxLayouts => 'Layouts';

  @override
  String get nyxLayoutsHint =>
      'The design of every screen. Each layout has its own color combinations.';

  @override
  String get nyxLayoutClassic => 'Classic';

  @override
  String get nyxLayoutClassicHint =>
      'The NX themes: matte cards and the neon ring.';

  @override
  String get nyxLayoutNeonGlass => 'Neon Glass';

  @override
  String get nyxLayoutNeonGlassHint =>
      'Frosted violet glass, a dotted globe and a glowing ring.';

  @override
  String get nyxLayoutAmoledPulse => 'AMOLED Pulse';

  @override
  String get nyxLayoutAmoledPulseHint =>
      'A true-black HUD: tick-mark rings, mono numerals and magenta brackets, with depth.';

  @override
  String get nyxLayoutDynamicAurora => 'Dynamic Aurora';

  @override
  String get nyxLayoutDynamicAuroraHint =>
      'Aurora gradients, bold type and Material You shapes.';

  @override
  String get nyxLayoutColors => 'Color combinations';

  @override
  String get nyxLayoutAmoled => 'AMOLED black';

  @override
  String get nyxLayoutAmoledHint =>
      'Pure black behind everything; saves power on OLED screens.';

  @override
  String get nyxLayoutDynamic => 'Dynamic color';

  @override
  String get nyxLayoutDynamicHint =>
      'Takes the accent from your wallpaper (Material You, Android 12 and newer).';

  @override
  String get nyxLayoutDynamicNone =>
      'This phone gives no wallpaper color (Android 12 and newer only), so the chosen combination stays.';

  @override
  String get nyxLayoutGlass => 'Glass transparency';

  @override
  String get nyxLayoutBlur => 'Blur';

  @override
  String get nyxLayoutBlurHint =>
      'The live blur shows with Full effects; the Lite look draws the glass without it.';

  @override
  String get nyxLayoutDepth => '3D depth';

  @override
  String get nyxLayoutDepthHint =>
      'Tilts the HUD ring back in perspective and raises the panels.';

  @override
  String get nyxPalVioletMagenta => 'Violet & Magenta';

  @override
  String get nyxPalCyberBlue => 'Cyber Blue';

  @override
  String get nyxPalRoseGold => 'Rose Gold';

  @override
  String get nyxPalEmerald => 'Emerald';

  @override
  String get nyxPalSunset => 'Sunset';

  @override
  String get nyxPalMagentaViolet => 'Magenta & Violet';

  @override
  String get nyxPalMint => 'Mint';

  @override
  String get nyxPalCyan => 'Cyan';

  @override
  String get nyxPalAmber => 'Amber';

  @override
  String get nyxPalRed => 'Red';

  @override
  String get nyxPalAurora => 'Violet, Magenta & Blue';

  @override
  String get nyxPalNorthern => 'Northern Green';

  @override
  String get nyxPalOcean => 'Ocean';

  @override
  String get nyxPalFlame => 'Flame';

  @override
  String get nyxPalCandy => 'Candy';

  @override
  String get nyxPalWallpaper => 'Wallpaper';

  @override
  String get nxLuxeTitle => 'Connection key test';

  @override
  String get nxLuxeRetest => 'Retest';

  @override
  String get nxLuxeGood => 'Excellent';

  @override
  String get nxLuxeUncertain => 'Unclear';

  @override
  String get nxLuxeFail => 'Failed';

  @override
  String get nyxLayoutEarthOrbit => 'Earth Orbit';

  @override
  String get nyxLayoutEarthOrbitHint =>
      'Muted slate, soft raised cards and a dark planet with thin numerals.';

  @override
  String get nyxLayoutMintShield => 'Mint Shield';

  @override
  String get nyxLayoutMintShieldHint =>
      'Pure black, rounded grey cards and a glowing mint power button.';

  @override
  String get nyxLayoutProtonCore => 'Proton Secure Core';

  @override
  String get nyxLayoutProtonCoreHint =>
      'Charcoal under an emerald aurora, glowing corner-bracket cards and an atom orb connect button.';

  @override
  String get nyxPalNorthernGreen => 'Northern Green';

  @override
  String get nyxPalEmeraldIce => 'Emerald Ice';

  @override
  String get nyxPalJade => 'Jade';

  @override
  String get nyxPalToxicLime => 'Toxic Lime';

  @override
  String get nyxPalArcticTeal => 'Arctic Teal';

  @override
  String get nyxHeroTunnelActive => 'Secure Tunnel Active';

  @override
  String get nyxLayoutEmberOrbit => 'Ember Orbit';

  @override
  String get nyxLayoutEmberOrbitHint =>
      'Black round a molten-orange glow, copper brackets and an amber orb among your servers.';

  @override
  String get nyxPalEmber => 'Ember';

  @override
  String get nyxPalCopper => 'Copper';

  @override
  String get nyxPalLava => 'Lava';

  @override
  String get nyxPalSolarGold => 'Solar Gold';

  @override
  String get nyxPalRoseEmber => 'Rose Ember';

  @override
  String get nyxFeatSecure => 'Secure connection';

  @override
  String get nyxFeatProtocol => 'Protocol';

  @override
  String get nyxFeatNoLogs => 'No logging';

  @override
  String get nyxLayoutDaylight => 'Daylight';

  @override
  String get nyxLayoutDaylightHint =>
      'Light: white cards on a lavender-to-mint sky, teal accents and dark text.';

  @override
  String get nyxPalDaylightTeal => 'Teal';

  @override
  String get nyxPalDaylightLilac => 'Lilac';

  @override
  String get nyxPalDaylightForest => 'Forest';

  @override
  String get nyxPalDaylightCoral => 'Coral';

  @override
  String get nyxFollowSystem => 'Follow system';

  @override
  String get nyxFollowSystemHint =>
      'Daylight while the phone is in light mode; your chosen layout in dark mode.';

  @override
  String get nyxPalSlateTeal => 'Slate teal';

  @override
  String get nyxPalSlateViolet => 'Slate violet';

  @override
  String get nyxPalGraphite => 'Graphite';

  @override
  String get nyxPalMidnightBlue => 'Midnight blue';

  @override
  String get nyxPalWarmAsh => 'Warm ash';

  @override
  String get nyxPalAqua => 'Aqua';

  @override
  String get nyxPalLime => 'Lime';

  @override
  String get nyxPalViolet => 'Violet';

  @override
  String get nyxHeroConnectionTime => 'Connection time';

  @override
  String get nyxHeroStaySafe => 'Connect to stay safe';

  @override
  String get nyxHeroStop => 'Stop';
}
