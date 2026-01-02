import 'package:flutter/material.dart';

class OrderDocument {
  OrderDocument({
    this.title,
    this.alt,
    this.size,
    this.type,
    this.path,
  });

  OrderDocument.fromJson(dynamic json) {
    title = json['title'];
    alt = json['alt'];
    size = json['size'];
    type = json['type'];
    path = json['path'];
  }

  String? title;
  String? alt;
  String? size;
  String? type;
  String? path;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['title'] = title;
    map['alt'] = alt;
    map['size'] = size;
    map['type'] = type;
    map['path'] = path;
    return map;
  }
}

class DocumentCategory {
  String? name;
  List<OrderDocument>? documents;

  DocumentCategory({this.name, this.documents});

  DocumentCategory.fromJson(dynamic json) {
    name = json['name'];
   // debugPrint("docs inside receive -> ${name}");
    if (json['documents'] != null) {
      documents = [];
      json['documents'].forEach((v) {
      //  debugPrint("docs inside receive -> ${v}");
        documents?.add(OrderDocument.fromJson(v));
      });


    }  else {
     // debugPrint("sorry docs are empty");
    }
  }

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['name'] = name;
    if (documents != null) {
      map['documents'] = documents?.map((v) => v.toJson()).toList();
    }
    return map;
  }
}


const String jsonData = '''
{
  "order_management": [
    {
      "title": "li-4",
      "alt": "li-4",
      "size": "754",
      "type": "image/png",
      "path": "/storage/web/uploads/2025/04/li-4.png"
    },
    {
      "title": "tw-4",
      "alt": "tw-4",
      "size": "821",
      "type": "image/png",
      "path": "/storage/web/uploads/2025/04/tw-4.png"
    },
    {
      "title": "tw-5",
      "alt": "tw-5",
      "size": "821",
      "type": "image/png",
      "path": "/storage/web/uploads/2025/04/tw-5.png"
    },
    {
      "title": "samplepdf",
      "alt": "samplepdf",
      "size": "142786",
      "type": "application/pdf",
      "path": "/storage/web/uploads/2025/04/samplepdf.pdf"
    },
    {
      "title": "samplepdf-1",
      "alt": "samplepdf-1",
      "size": "142786",
      "type": "application/pdf",
      "path": "/storage/web/uploads/2025/04/samplepdf-1.pdf"
    },
    {
      "title": "samplepdf-3",
      "alt": "samplepdf-3",
      "size": "142786",
      "type": "application/pdf",
      "path": "/storage/web/uploads/2025/04/samplepdf-3.pdf"
    },
    {
      "title": "samplepdf-4",
      "alt": "samplepdf-4",
      "size": "142786",
      "type": "application/pdf",
      "path": "/storage/web/uploads/2025/04/samplepdf-4.pdf"
    },
    {
      "title": "samplepdf-5",
      "alt": "samplepdf-5",
      "size": "142786",
      "type": "application/pdf",
      "path": "/storage/web/uploads/2025/04/samplepdf-5.pdf"
    },
    {
      "title": "samplepdf-6",
      "alt": "samplepdf-6",
      "size": "142786",
      "type": "application/pdf",
      "path": "/storage/web/uploads/2025/04/samplepdf-6.pdf"
    },
    {
      "title": "samplepdf-7",
      "alt": "samplepdf-7",
      "size": "142786",
      "type": "application/pdf",
      "path": "/storage/web/uploads/2025/04/samplepdf-7.pdf"
    },
    {
      "title": "samplepdf-8",
      "alt": "samplepdf-8",
      "size": "142786",
      "type": "application/pdf",
      "path": "/storage/web/uploads/2025/04/samplepdf-8.pdf"
    },
    {
      "title": "samplepdf-9",
      "alt": "samplepdf-9",
      "size": "142786",
      "type": "application/pdf",
      "path": "/storage/web/uploads/2025/04/samplepdf-9.pdf"
    },
    {
      "title": "samplepdf-10",
      "alt": "samplepdf-10",
      "size": "142786",
      "type": "application/pdf",
      "path": "/storage/web/uploads/2025/04/samplepdf-10.pdf"
    },
    {
      "title": "samplepdf-11",
      "alt": "samplepdf-11",
      "size": "142786",
      "type": "application/pdf",
      "path": "/storage/web/uploads/2025/04/samplepdf-11.pdf"
    },
    {
      "title": "samplepdf-12",
      "alt": "samplepdf-12",
      "size": "142786",
      "type": "application/pdf",
      "path": "/storage/web/uploads/2025/04/samplepdf-12.pdf"
    },
    {
      "title": "samplepdf-13",
      "alt": "samplepdf-13",
      "size": "142786",
      "type": "application/pdf",
      "path": "/storage/web/uploads/2025/04/samplepdf-13.pdf"
    },
    {
      "title": "samplepdf-14",
      "alt": "samplepdf-14",
      "size": "142786",
      "type": "application/pdf",
      "path": "/storage/web/uploads/2025/04/samplepdf-14.pdf"
    },
    {
      "title": "samplepdf-15",
      "alt": "samplepdf-15",
      "size": "142786",
      "type": "application/pdf",
      "path": "/storage/web/uploads/2025/04/samplepdf-15.pdf"
    },
    {
      "title": "samplepdf-16",
      "alt": "samplepdf-16",
      "size": "142786",
      "type": "application/pdf",
      "path": "/storage/web/uploads/2025/04/samplepdf-16.pdf"
    },
    {
      "title": "samplepdf-17",
      "alt": "samplepdf-17",
      "size": "142786",
      "type": "application/pdf",
      "path": "/storage/web/uploads/2025/04/samplepdf-17.pdf"
    },
    {
      "title": "samplepdf-18",
      "alt": "samplepdf-18",
      "size": "142786",
      "type": "application/pdf",
      "path": "/storage/web/uploads/2025/04/samplepdf-18.pdf"
    },
    {
      "title": "samplepdf-19",
      "alt": "samplepdf-19",
      "size": "142786",
      "type": "application/pdf",
      "path": "/storage/web/uploads/2025/04/samplepdf-19.pdf"
    },
    {
      "title": "samplepdf-20",
      "alt": "samplepdf-20",
      "size": "142786",
      "type": "application/pdf",
      "path": "/storage/web/uploads/2025/04/samplepdf-20.pdf"
    }
  ],
  "extra_charges": [
    {
      "title": "app-creative-oman-1",
      "alt": "app-creative-oman-1",
      "size": "1225908",
      "type": "image/jpeg",
      "path": "/storage/web/uploads/2025/04/app-creative-oman-1.jpg"
    },
    {
      "title": "samplepdf-2",
      "alt": "samplepdf-2",
      "size": "142786",
      "type": "application/pdf",
      "path": "/storage/web/uploads/2025/04/samplepdf-2.pdf"
    }
  ]
}
''';


