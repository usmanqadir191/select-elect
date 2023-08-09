class Links {
  Links({
    this.first,
    this.last,
    this.prev,
    this.next,
    this.url,
    this.label,
    this.active,
  });

  Links.fromJson(dynamic json) {
    first = json['first'];
    last = json['last'];
    prev = json['prev'];
    next = json['next'];
    url = json['url'];
    label = json['label'];
    active = json['active'];
  }

  String? first;
  String? last;
  dynamic prev;
  dynamic next;
  dynamic url;
  String? label;
  bool? active;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['first'] = first;
    map['last'] = last;
    map['prev'] = prev;
    map['next'] = next;
    map['url'] = url;
    map['label'] = label;
    map['active'] = active;
    return map;
  }
}
