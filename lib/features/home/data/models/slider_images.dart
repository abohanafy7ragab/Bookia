class SliderResponse {
  final SliderData data;
  final String message;
  final List<dynamic> error;
  final int status;

  SliderResponse({
    required this.data,
    required this.message,
    required this.error,
    required this.status,
  });

  factory SliderResponse.fromJson(Map<String, dynamic> json) {
    return SliderResponse(
      data: SliderData.fromJson(json['data'] ?? {}),
      message: json['message'] ?? '',
      error: List<dynamic>.from(json['error'] ?? []),
      status: json['status'] ?? 0,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'data': data.toJson(),
      'message': message,
      'error': error,
      'status': status,
    };
  }
}

class SliderData {
  final List<SliderItem> sliders;

  SliderData({
    required this.sliders,
  });

  factory SliderData.fromJson(Map<String, dynamic> json) {
    return SliderData(
      sliders: (json['sliders'] as List<dynamic>? ?? [])
          .map((item) => SliderItem.fromJson(item))
          .toList(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'sliders': sliders.map((item) => item.toJson()).toList(),
    };
  }
}

class SliderItem {
  final String image;

  SliderItem({
    required this.image,
  });

  factory SliderItem.fromJson(Map<String, dynamic> json) {
    return SliderItem(
      image: json['image'] ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'image': image,
    };
  }
}