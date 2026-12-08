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
    required this.dateLabel,
    required this.timeLabel,
    required this.venueName,
    required this.address,
    required this.mapsUrl,
    required this.isDarkCard,
  });

  final String title;
  final String dateLabel;
  final String timeLabel;
  final String venueName;
  final String address;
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
        'Desa Laju - Kec. Langgudu - Kab. Bima',
    instagram: '@wiwiekmaryanti31',
    photoUrl:
        'assets/images/wiwik.jpg',
  );

  static const CouplePerson groom = CouplePerson(
    role: 'THE GROOM',
    shortName: 'Yustian',
    fullName: 'Yustian',
    parentsInfo: 'Putra dari Bapak Abidin & Ibu Aisyah',
    bio:
        'Kandai 1 - Kec. Dompu - Kab. Dompu',
    instagram: '@yustian02',
    photoUrl:
        'assets/images/yustian1.jpg',
  );

  static const List<StoryMilestone> storyMilestones = [
    StoryMilestone(
      year: '2023',
      title: 'Awal Pertemuan',
      description:
          'Berawal dari sebuah pertemuan tak terduga di TikTok pada tahun 2023. Dari sekadar sapaan ringan di layar ponsel, tumbuh percakapan hangat yang perlahan mendekatkan dua hati.',
      photoUrl:
          'assets/images/story/3.jpg',
    ),
    StoryMilestone(
      year: '2024',
      title: 'Saling Mengenal & Bertumbuh',
      description:
          'Waktu berjalan membawa kami lebih dekat. Berbagi cerita, tawa, dan doa membuat kami semakin yakin bahwa ketulusan adalah alasan terbaik untuk terus berjalan beriringan.',
      photoUrl:
          'assets/images/story/1.jpg',
    ),
    StoryMilestone(
      year: '2025',
      title: 'Menyatukan Niat',
      description:
          'Tanpa banyak keraguan, kami memantapkan hati untuk melangkah ke jenjang yang lebih serius—menyiapkan masa depan bersama dalam ridho Tuhan dan restu kedua keluarga.',
      photoUrl:
          'assets/images/story/2.jpg',
    ),
    StoryMilestone(
      year: '2026',
      title: 'Hari Bahagia',
      description:
          'Dengan penuh syukur serta doa dari orang-orang tercinta, kami resmi mengikat janji suci untuk memulai babak baru sebagai suami dan istri.',
      photoUrl:
          'assets/images/story/4.jpg',
    ),
  ];

  static const List<WeddingEventDetail> events = [
    WeddingEventDetail(
      title: 'Akad Nikah',
      dateLabel: 'Sabtu, 12 Desember 2026',
      timeLabel: '09:30 — Selesai WITA',
      venueName: 'Kediaman Mempelai Wanita',
      address: 'Dusun Karano RT.01/RW.01, Desa Laju Kec Langgudu - Kab Bima',
      mapsUrl: 'https://maps.app.goo.gl/Dvzz31wSVmJJoG6P8',
      isDarkCard: true,
    ),
    WeddingEventDetail(
      title: 'Resepsi',
      dateLabel: 'Sabtu, 12 Desember 2026',
      timeLabel: '15:30 — Selesai WITA',
      venueName: 'Lapangan UPT Desa Laju',
      address: 'Desa Laju Kecamatan Langgudu Kabupaten Bima',
      mapsUrl: 'https://maps.app.goo.gl/HgPfpC8tFird6UkQ9',
      isDarkCard: false,
    ),
  ];

  static const List<String> galleryPhotos = [
    'assets/images/galery/1.jpg',
    'assets/images/galery/2.jpg',
    'assets/images/galery/3.jpg',
    'assets/images/galery/4.jpg',
    'assets/images/galery/5.jpg',
    'assets/images/galery/6.jpg',
    'assets/images/galery/7.jpg',
    'assets/images/galery/8.jpg',
    'assets/images/galery/9.jpg',
    'assets/images/galery/10.jpg',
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
      'Dusun Karano RT.01/RW.01, Desa Laju Kec Langgudu - Kab Bima';

  static const List<WeddingWish> initialWishes = <WeddingWish>[];
}

