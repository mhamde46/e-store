import '../models/auction_model.dart';
import '../services/auction_service.dart';

class AuctionProvider with ChangeNotifier {
  final AuctionService _auctionService = AuctionService();
  
  List<AuctionModel> _activeAuctions = [];
  List<AuctionModel> _endedAuctions = [];
  List<AuctionModel> _myAuctions = [];
  
  bool _isLoading = false;
  bool _isLoadingMore = false;
  bool _isPlacingBid = false;
  String? _errorMessage;
  
  // Getters
  List<AuctionModel> get activeAuctions => _activeAuctions;
  List<AuctionModel> get endedAuctions => _endedAuctions;
  List<AuctionModel> get myAuctions => _myAuctions;
  bool get isLoading => _isLoading;
  bool get isLoadingMore => _isLoadingMore;
  bool get isPlacingBid => _isPlacingBid;
  String? get errorMessage => _errorMessage;

  // Load active auctions
  Future<void> loadActiveAuctions({bool refresh = false}) async {
    try {
      if (refresh || _activeAuctions.isEmpty) {
        _setLoading(true);