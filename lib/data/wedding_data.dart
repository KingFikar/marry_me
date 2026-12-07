class CouplePerson {
  const CouplePerson({
    required this.role,
    required this.shortName,
    required this.fullName,
    required this.parentsInfo,
    required this.bio,
    required this.instagram,
    required this.photoUrl,
  });

  final String role;
  final String shortName;
  final String fullName;
  final String parentsInfo;
  final String bio;
  final String instagram;
  final String photoUrl;
}

class StoryMilestone {
  const StoryMilestone({
    required this.year,
    required this.title,
    required this.description,
    required this.photoUrl,
  });

  final String year;
  final String title;
  final String description;
  final String photoUrl;
}

class WeddingEventDetail {
  const WeddingEventDetail({
    required this.title,
    required this.subtitle,
    required this.dateLabel,
    required this.timeLabel,
    required this.venueName,
    required this.address,
    required this.dressCode,
    required this.mapsUrl,
    required this.isDarkCard,
  });

  final String title;
  final String subtitle;
  final String dateLabel;
  final String timeLabel;
  final String venueName;
  final String address;
  final String dressCode;
  final String mapsUrl;
  final bool isDarkCard;
}

class BankGiftAccount {
  const BankGiftAccount({
    required this.bankName,
    required this.accountNumber,
    required this.accountHolder,
  });

  final String bankName;
  final String accountNumber;
  final String accountHolder;
}

class WeddingWish {
  const WeddingWish({
    required this.guestName,
    required this.attendance,
    required this.guestCount,
    required this.message,
    required this.timestampLabel,
  });

  final String guestName;
  final String attendance;
  final int guestCount;
  final String message;
  final String timestampLabel;
}

class WeddingData {
  WeddingData._();

  static const String monogram = 'W & Y';
  static const String coupleDisplay = 'Wiwiek & Yustian';
  static const String weddingDateReadable = 'Sabtu, 12 Desember 2026';
  static const String weddingLocationShort = 'Laju, Langgudu, Bima, NTB';
  static final DateTime weddingDateTime =
      DateTime.utc(2026, 12, 12, 1, 30, 0); // 12 Desember 2026, 09:30 WITA (UTC+8)

  static const String coverPhotoUrl = 'assets/images/foto1.1.jpg';

  static const String heroPhotoUrl =
      'assets/images/foto2.1.jpg';

  static const String sacredQuote =
      '“Dan di antara tanda-tanda kekuasaan-Nya ialah Dia menciptakan untukmu pasangan hidup dari jenismu sendiri, supaya kamu cenderung dan merasa tenteram kepadanya, dan dijadikan-Nya di antaramu rasa kasih dan sayang.”';
  static const String sacredQuoteSource = 'QS. AR-RUM : 21';

  static const CouplePerson bride = CouplePerson(
    role: 'THE BRIDE',
    shortName: 'Wiwiek',
    fullName: 'Wiwiek Maryanti',
    parentsInfo: 'Putri ketiga dari Bapak Sur,ah Ak, S.Pd & Ibu Sa,ati',
    bio:
        'Seorang arsitek interior yang mencintai garis minimalis, kopi hitam di pagi hari, dan fotografi analog.',
    instagram: '@wiwiekmaryanti31',
    photoUrl:
        'assets/images/wiwik.png',
  );

  static const CouplePerson groom = CouplePerson(
    role: 'THE GROOM',
    shortName: 'Yustian',
    fullName: 'Yustian',
    parentsInfo: 'Putra dari Bapak Abidin & Ibu Aisyah',
    bio:
        'Seorang perencana strategis yang menyukai musik jazz klasik, arsitektur modern, dan perjalanan senyap.',
    instagram: '@yustian02',
    photoUrl:
        'assets/images/yustian1.png',
  );

  static const List<StoryMilestone> storyMilestones = [
    StoryMilestone(
      year: '2023',
      title: 'Awal Pertemuan',
      description:
          'Berawal dari sebuah pertemuan tak terduga di TikTok pada tahun 2023. Dari sekadar sapaan ringan di layar ponsel, tumbuh percakapan hangat yang perlahan mendekatkan dua hati.',
      photoUrl:
          'assets/images/story/3.png',
    ),
    StoryMilestone(
      year: '2024',
      title: 'Saling Mengenal & Bertumbuh',
      description:
          'Waktu berjalan membawa kami lebih dekat. Berbagi cerita, tawa, dan doa membuat kami semakin yakin bahwa ketulusan adalah alasan terbaik untuk terus berjalan beriringan.',
      photoUrl:
          'assets/images/story/1.png',
    ),
    StoryMilestone(
      year: '2025',
      title: 'Menyatukan Niat',
      description:
          'Tanpa banyak keraguan, kami memantapkan hati untuk melangkah ke jenjang yang lebih serius—menyiapkan masa depan bersama dalam ridho Tuhan dan restu kedua keluarga.',
      photoUrl:
          'assets/images/story/2.png',
    ),
    StoryMilestone(
      year: '2026',
      title: 'Hari Bahagia',
      description:
          'Dengan penuh syukur serta doa dari orang-orang tercinta, kami resmi mengikat janji suci untuk memulai babak baru sebagai suami dan istri.',
      photoUrl:
          'assets/images/story/4.png',
    ),
  ];

  static const List<WeddingEventDetail> events = [
    WeddingEventDetail(
      title: 'Akad Nikah',
      subtitle: 'SACRED CEREMONY',
      dateLabel: 'Sabtu, 19 Desember 2026',
      timeLabel: '08:00 — 10:00 WIB',
      venueName: 'The Glasshouse Pavilion',
      address: 'Jl. Wijaya Kusuma No. 18, Kebayoran Baru, Jakarta Selatan',
      dressCode: 'Pure White / Ivory Formal',
      mapsUrl: 'https://maps.google.com/?q=Kebayoran+Baru+Jakarta+Selatan',
      isDarkCard: true,
    ),
    WeddingEventDetail(
      title: 'Resepsi Pernikahan',
      subtitle: 'EVENING GALA RECEPTION',
      dateLabel: 'Sabtu, 19 Desember 2026',
      timeLabel: '18:30 — 21:30 WIB',
      venueName: 'The Ritz-Carlton Grand Ballroom',
      address: 'Jl. DR. Ide Anak Agung Gde Agung Kav. E.1.1, Mega Kuningan, Jakarta',
      dressCode: 'Black Tie / Monochrome Elegance',
      mapsUrl: 'https://maps.google.com/?q=Mega+Kuningan+Jakarta',
      isDarkCard: false,
    ),
  ];

  static const List<String> galleryPhotos = [
    'assets/images/galery/1.png',
    'assets/images/galery/2.png',
    'assets/images/galery/3.png',
    'assets/images/galery/4.png',
    'assets/images/galery/5.png',
    'assets/images/galery/6.png',
    'assets/images/galery/7.png',
    'assets/images/galery/8.png',
    'assets/images/galery/9.png',
    'assets/images/galery/10.png',
  ];

  static const List<BankGiftAccount> bankAccounts = [
    BankGiftAccount(
      bankName: 'BANK NEGARA INDONESIA (BNI)',
      accountNumber: '0448309190',
      accountHolder: 'Wiwiek Maryanti',
    ),
    BankGiftAccount(
      bankName: 'BANK RAKYAT INDONESIA (BRI)',
      accountNumber: '027 2010 2971 7534',
      accountHolder: 'Yustian',
    ),
  ];

  static const String giftDeliveryAddress =
      'Jl. Senopati Raya No. 42, Kebayoran Baru, Jakarta Selatan 12190';

  static const List<WeddingWish> initialWishes = [
    WeddingWish(
      guestName: 'Nadia & Kevin',
      attendance: 'Hadir',
      guestCount: 2,
      message:
          'Selamat menempuh hidup baru Adeline & Rafael! Semoga selalu dilimpahi kebahagiaan, kesetiaan, dan cinta yang tak lekang oleh waktu.',
      timestampLabel: '2 jam yang lalu',
    ),
    WeddingWish(
      guestName: 'Bapak & Ibu Pratama',
      attendance: 'Hadir',
      guestCount: 2,
      message:
          'Barakallahu lakuma wa baraka alaikuma. Semoga menjadi keluarga yang sakinah, mawaddah, warahmah hingga akhir hayat.',
      timestampLabel: '5 jam yang lalu',
    ),
    WeddingWish(
      guestName: 'Clarissa Wijaya',
      attendance: 'Hadir',
      guestCount: 1,
      message:
          'So happy for both of you! Can’t wait to celebrate your timeless black & white evening together.',
      timestampLabel: '1 hari yang lalu',
    ),
  ];
}

