// Модель для элемента меню
class ModuleMockup {
  final String id;
  final String? parentId;
  final int orderNumber;
  final String name;
  final String displayName;
  final String url;
  final String icon;
  final String type;
  final List<ModuleMockup> submenus;

  const ModuleMockup({
    required this.id,
    this.parentId,
    required this.orderNumber,
    required this.name,
    required this.displayName,
    required this.url,
    required this.icon,
    required this.type,
    this.submenus = const [],
  });

  factory ModuleMockup.fromJson(Map<String, dynamic> json) {
    return ModuleMockup(
      id: json['id'],
      parentId: json['parentId'],
      orderNumber: json['orderNumber'],
      name: json['name'],
      displayName: json['displayName'],
      url: json['url'],
      icon: json['icon'],
      type: json['type'],
      submenus:
          (json['submenus'] as List<dynamic>?)
              ?.map((item) => ModuleMockup.fromJson(item))
              .toList() ??
          [],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'parentId': parentId,
      'orderNumber': orderNumber,
      'name': name,
      'displayName': displayName,
      'url': url,
      'icon': icon,
      'type': type,
      'submenus': submenus.map((item) => item.toJson()).toList(),
    };
  }

  // Проверяет, является ли элемент конечным (leaf node)
  bool get isLeaf => submenus.isEmpty;

  // Проверяет, есть ли у элемента дочерние элементы
  bool get hasChildren => submenus.isNotEmpty;
}

// Класс для мок-данных
class NavigationMockup {
  static final List<ModuleMockup> menuItems = [
    // Stock Management
    const ModuleMockup(
      id: "5e0ac3c2-5561-4c71-8b83-1d8bfa024b2f",
      parentId: null,
      orderNumber: 1,
      name: "Stock Management",
      displayName: "Stock Management",
      url: "/stock-management",
      icon:
          "<svg xmlns=\"http://www.w3.org/2000/svg\" width=\"18\" height=\"18\" viewBox=\"0 0 24 24\" fill=\"none\" stroke=\"currentColor\" stroke-width=\"2\" stroke-linecap=\"round\" stroke-linejoin=\"round\" class=\"lucide lucide-warehouse-icon lucide-warehouse\"><path d=\"M18 21V10a1 1 0 0 0-1-1H7a1 1 0 0 0-1 1v11\"/><path d=\"M22 19a2 2 0 0 1-2 2H4a2 2 0 0 1-2-2V8a2 2 0 0 1 1.132-1.803l7.95-3.974a2 2 0 0 1 1.837 0l7.948 3.974A2 2 0 0 1 22 8z\"/><path d=\"M6 13h12\"/><path d=\"M6 17h12\"/></svg>",
      type: "DOCUMENT",
      submenus: [
        ModuleMockup(
          id: "5e95a8a7-69eb-4e68-88ea-29e26bf1181c",
          parentId: "5e0ac3c2-5561-4c71-8b83-1d8bfa024b2f",
          orderNumber: 16,
          name: "Definition Cards",
          displayName: "Definition Cards",
          url: "/definition-cards",
          icon:
              "<svg xmlns=\"http://www.w3.org/2000/svg\" width=\"18\" height=\"18\" viewBox=\"0 0 24 24\" fill=\"none\" stroke=\"currentColor\" stroke-width=\"2\" stroke-linecap=\"round\" stroke-linejoin=\"round\" class=\"lucide lucide-id-card-icon lucide-id-card\"><path d=\"M16 10h2\"/><path d=\"M16 14h2\"/><path d=\"M6.17 15a3 3 0 0 1 5.66 0\"/><circle cx=\"9\" cy=\"11\" r=\"2\"/><rect x=\"2\" y=\"5\" width=\"20\" height=\"14\" rx=\"2\"/></svg>",
          type: "DOCUMENT",
          submenus: [
            ModuleMockup(
              id: "37846ac3-7fcb-4bb9-adb5-32f7cdd52dc5",
              parentId: "5e95a8a7-69eb-4e68-88ea-29e26bf1181c",
              orderNumber: 41,
              name: "Product Definitions",
              displayName: "Product Definitions",
              url: "/product-definition-card",
              icon: "/",
              type: "DOCUMENT",
            ),
            ModuleMockup(
              id: "4ef31d61-5f9c-439b-8c15-d725871fe04f",
              parentId: "5e95a8a7-69eb-4e68-88ea-29e26bf1181c",
              orderNumber: 42,
              name: "Main Group Definitions",
              displayName: "Main Group Definitions",
              url: "/main-group",
              icon: "/",
              type: "DOCUMENT",
            ),
            ModuleMockup(
              id: "4ef31d61-5f9c-439b-8c15-d725871fe04f",
              parentId: "5e95a8a7-69eb-4e68-88ea-29e26bf1181c",
              orderNumber: 42,
              name: "Subgroup Definitions",
              displayName: "Subgroup Definitions",
              url: "/sub-group",
              icon: "/",
              type: "DOCUMENT",
            ),
            ModuleMockup(
              id: "4ef31d61-5f9c-439b-8c15-d725871fe04f",
              parentId: "5e95a8a7-69eb-4e68-88ea-29e26bf1181c",
              orderNumber: 42,
              name: "Brads Definitions",
              displayName: "Brads Definitions",
              url: "/brands",
              icon: "/",
              type: "DOCUMENT",
            ),
            ModuleMockup(
              id: "4ef31d61-5f9c-439b-8c15-d725871fe04f",
              parentId: "5e95a8a7-69eb-4e68-88ea-29e26bf1181c",
              orderNumber: 42,
              name: "Manufacturers Definitions",
              displayName: "Manufacturers Definitions",
              url: "/manufacturers",
              icon: "/",
              type: "DOCUMENT",
            ),
            ModuleMockup(
              id: "4ef31d61-5f9c-439b-8c15-d725871fe04f",
              parentId: "5e95a8a7-69eb-4e68-88ea-29e26bf1181c",
              orderNumber: 42,
              name: "Categories Definitions",
              displayName: "Categories Definitions",
              url: "/categories",
              icon: "/",
              type: "DOCUMENT",
            ),
            ModuleMockup(
              id: "4ef31d61-5f9c-439b-8c15-d725871fe04f",
              parentId: "5e95a8a7-69eb-4e68-88ea-29e26bf1181c",
              orderNumber: 42,
              name: "Shelves Definitions",
              displayName: "Shelves Definitions",
              url: "/shelves",
              icon: "/",
              type: "DOCUMENT",
            ),
            ModuleMockup(
              id: "4ef31d61-5f9c-439b-8c15-d725871fe04f",
              parentId: "5e95a8a7-69eb-4e68-88ea-29e26bf1181c",
              orderNumber: 42,
              name: "Units Definitions",
              displayName: "Units Definitions",
              url: "/units",
              icon: "/",
              type: "DOCUMENT",
            ),
            ModuleMockup(
              id: "4ef31d61-5f9c-439b-8c15-d725871fe04f",
              parentId: "5e95a8a7-69eb-4e68-88ea-29e26bf1181c",
              orderNumber: 42,
              name: "Barcodes Definitions",
              displayName: "Barcodes Definitions",
              url: "/barcodes",
              icon: "/",
              type: "DOCUMENT",
            ),

            ModuleMockup(
              id: "4ef31d61-5f9c-439b-8c15-d725871fe04f",
              parentId: "5e95a8a7-69eb-4e68-88ea-29e26bf1181c",
              orderNumber: 42,
              name: "Warehouses Definitions",
              displayName: "Warehouses Definitions",
              url: "/warehouses",
              icon: "/",
              type: "DOCUMENT",
            ),
            ModuleMockup(
              id: "4ef31d61-5f9c-439b-8c15-d725871fe04f",
              parentId: "5e95a8a7-69eb-4e68-88ea-29e26bf1181c",
              orderNumber: 42,
              name: "Colors Definitions",
              displayName: "Colors Definitions",
              url: "/colors",
              icon: "/",
              type: "DOCUMENT",
            ),
            ModuleMockup(
              id: "4ef31d61-5f9c-439b-8c15-d725871fe04f",
              parentId: "5e95a8a7-69eb-4e68-88ea-29e26bf1181c",
              orderNumber: 42,
              name: "Price Type",
              displayName: "Price Type",
              url: "/price-type",
              icon: "/",
              type: "DOCUMENT",
            ),
          ],
        ),
        ModuleMockup(
          id: "4c54497a-b077-4086-8638-858e19034f9e",
          parentId: "5e0ac3c2-5561-4c71-8b83-1d8bfa024b2f",
          orderNumber: 17,
          name: "Documents",
          displayName: "Documents",
          url: "/documents",
          icon:
              "<svg xmlns=\"http://www.w3.org/2000/svg\" width=\"18\" height=\"18\" viewBox=\"0 0 24 24\" fill=\"none\" stroke=\"currentColor\" stroke-width=\"2\" stroke-linecap=\"round\" stroke-linejoin=\"round\" class=\"lucide lucide-file-text-icon lucide-file-text\"><path d=\"M15 2H6a2 2 0 0 0-2 2v16a2 2 0 0 0 2 2h12a2 2 0 0 0 2-2V7Z\"/><path d=\"M14 2v4a2 2 0 0 0 2 2h4\"/><path d=\"M10 9H8\"/><path d=\"M16 13H8\"/><path d=\"M16 17H8\"/></svg>",
          type: "DOCUMENT",
          submenus: [
            ModuleMockup(
              id: "2e2601b7-2236-451a-80c9-b13f8dba58d4",
              parentId: "4c54497a-b077-4086-8638-858e19034f9e",
              orderNumber: 45,
              name: "Warehouse entry",
              displayName: "Warehouse entry",
              url: "/transfer-entry-warehouse-document",
              icon: "/",
              type: "DOCUMENT",
            ),
            ModuleMockup(
              id: "cca6082f-6d04-4363-9255-a7c8f4a62e52",
              parentId: "4c54497a-b077-4086-8638-858e19034f9e",
              orderNumber: 46,
              name: "Warehouse Exit",
              displayName: "Warehouse exit",
              url: "/warehouse-exit",
              icon: "/",
              type: "DOCUMENT",
            ),
            ModuleMockup(
              id: "cca6082f-6d04-4363-9255-a7c8f4a62e52",
              parentId: "4c54497a-b077-4086-8638-858e19034f9e",
              orderNumber: 46,
              name: "Warehouse count entry",
              displayName: "Warehouse count entry",
              url: "/warehouse-count-entry",
              icon: "/",
              type: "DOCUMENT",
            ),
            ModuleMockup(
              id: "cca6082f-6d04-4363-9255-a7c8f4a62e52",
              parentId: "4c54497a-b077-4086-8638-858e19034f9e",
              orderNumber: 46,
              name: "Warehouse count exit",
              displayName: "Warehouse count exit",
              url: "/warehouse-count-exit",
              icon: "/",
              type: "DOCUMENT",
            ),
            ModuleMockup(
              id: "cca6082f-6d04-4363-9255-a7c8f4a62e52",
              parentId: "4c54497a-b077-4086-8638-858e19034f9e",
              orderNumber: 46,
              name: "Warehouse transfer",
              displayName: "Warehouse transfer",
              url: "/warehouse-transfer",
              icon: "/",
              type: "DOCUMENT",
            ),
            ModuleMockup(
              id: "cca6082f-6d04-4363-9255-a7c8f4a62e52",
              parentId: "4c54497a-b077-4086-8638-858e19034f9e",
              orderNumber: 46,
              name: "Warehouse shipping",
              displayName: "Warehouse shipping",
              url: "/warehouse-shipping",
              icon: "/",
              type: "DOCUMENT",
            ),
            ModuleMockup(
              id: "cca6082f-6d04-4363-9255-a7c8f4a62e52",
              parentId: "4c54497a-b077-4086-8638-858e19034f9e",
              orderNumber: 46,
              name: "Warehouse consumable exit",
              displayName: "Warehouse consumable exit",
              url: "/warehouse-consumable-exit",
              icon: "/",
              type: "DOCUMENT",
            ),
            ModuleMockup(
              id: "cca6082f-6d04-4363-9255-a7c8f4a62e52",
              parentId: "4c54497a-b077-4086-8638-858e19034f9e",
              orderNumber: 46,
              name: "Sale Waybill",
              displayName: "Sale Waybill",
              url: "/sale-waybill",
              icon: "/",
              type: "DOCUMENT",
            ),
          ],
        ),
      ],
    ),

    // Sales Management
    const ModuleMockup(
      id: "ac255e9e-101e-471c-bd2c-9884e06625b2",
      parentId: null,
      orderNumber: 2,
      name: "Sales Management",
      displayName: "Sales Management",
      url: "/sales-management",
      icon:
          "<svg xmlns=\"http://www.w3.org/2000/svg\" width=\"18\" height=\"18\" viewBox=\"0 0 24 24\" fill=\"none\" stroke=\"currentColor\" stroke-width=\"2\" stroke-linecap=\"round\" stroke-linejoin=\"round\" class=\"lucide lucide-shopping-basket-icon lucide-shopping-basket\"><path d=\"m15 11-1 9\"/><path d=\"m19 11-4-7\"/><path d=\"M2 11h20\"/><path d=\"m3.5 11 1.6 7.4a2 2 0 0 0 2 1.6h9.8a2 2 0 0 0 2-1.6l1.7-7.4\"/><path d=\"M4.5 15.5h15\"/><path d=\"m5 11 4-7\"/><path d=\"m9 11 1 9\"/></svg>",
      type: "DOCUMENT",
      submenus: [
        ModuleMockup(
          id: "29201952-8bba-4126-9e62-194fdac1fed4",
          parentId: "ac255e9e-101e-471c-bd2c-9884e06625b2",
          orderNumber: 21,
          name: "Definition Cards",
          displayName: "Definition Cards",
          url: "/definition-cards",
          icon:
              "<svg xmlns=\"http://www.w3.org/2000/svg\" width=\"18\" height=\"18\" viewBox=\"0 0 24 24\" fill=\"none\" stroke=\"currentColor\" stroke-width=\"2\" stroke-linecap=\"round\" stroke-linejoin=\"round\" class=\"lucide lucide-id-card-icon lucide-id-card\"><path d=\"M16 10h2\"/><path d=\"M16 14h2\"/><path d=\"M6.17 15a3 3 0 0 1 5.66 0\"/><circle cx=\"9\" cy=\"11\" r=\"2\"/><rect x=\"2\" y=\"5\" width=\"20\" height=\"14\" rx=\"2\"/></svg>",
          type: "DOCUMENT",
          submenus: [
            ModuleMockup(
              id: "73611e77-50db-4f54-a2bc-1a43b66d80db",
              parentId: "29201952-8bba-4126-9e62-194fdac1fed4",
              orderNumber: 55,
              name: "Customer Definition Card",
              displayName: "Customer Definition Card",
              url: "/customer-definition-card",
              icon: "/",
              type: "DOCUMENT",
            ),
            ModuleMockup(
              id: "0a22475c-797b-414d-b64f-8124822319e5",
              parentId: "29201952-8bba-4126-9e62-194fdac1fed4",
              orderNumber: 56,
              name: "Address Definition Card",
              displayName: "Address Definition Card",
              url: "/address-definition-card",
              icon: "/",
              type: "DOCUMENT",
            ),
          ],
        ),
      ],
    ),

    // Financial Management
    const ModuleMockup(
      id: "1e77de35-3532-4e44-8612-5f0c19c6a98f",
      parentId: null,
      orderNumber: 4,
      name: "Financial Management",
      displayName: "Financial Management",
      url: "/financial-management",
      icon:
          "<svg xmlns=\"http://www.w3.org/2000/svg\" width=\"18\" height=\"18\" viewBox=\"0 0 24 24\" fill=\"none\" stroke=\"currentColor\" stroke-width=\"2\" stroke-linecap=\"round\" stroke-linejoin=\"round\" class=\"lucide lucide-wallet-icon lucide-wallet\"><path d=\"M19 7V4a1 1 0 0 0-1-1H5a2 2 0 0 0 0 4h15a1 1 0 0 1 1 1v4h-3a2 2 0 0 0 0 4h3a1 1 0 0 0 1-1v-2a1 1 0 0 0-1-1\"/><path d=\"M3 5v14a2 2 0 0 0 2 2h15a1 1 0 0 0 1-1v-4\"/></svg>",
      type: "DOCUMENT",
      submenus: [
        ModuleMockup(
          id: "ca621010-fd06-46c8-a509-f693d7197546",
          parentId: "1e77de35-3532-4e44-8612-5f0c19c6a98f",
          orderNumber: 31,
          name: "Definition Cards",
          displayName: "Definition Cards",
          url: "/definition-cards",
          icon:
              "<svg xmlns=\"http://www.w3.org/2000/svg\" width=\"18\" height=\"18\" viewBox=\"0 0 24 24\" fill=\"none\" stroke=\"currentColor\" stroke-width=\"2\" stroke-linecap=\"round\" stroke-linejoin=\"round\" class=\"lucide lucide-id-card-icon lucide-id-card\"><path d=\"M16 10h2\"/><path d=\"M16 14h2\"/><path d=\"M6.17 15a3 3 0 0 1 5.66 0\"/><circle cx=\"9\" cy=\"11\" r=\"2\"/><rect x=\"2\" y=\"5\" width=\"20\" height=\"14\" rx=\"2\"/></svg>",
          type: "DOCUMENT",
          submenus: [
            ModuleMockup(
              id: "5948ecf1-de7b-4694-a221-47cd9092a3e7",
              parentId: "ca621010-fd06-46c8-a509-f693d7197546",
              orderNumber: 80,
              name: "Cash register Definition Card",
              displayName: "Cash register Definition Card",
              url: "/cash-register-definition-card",
              icon: "/",
              type: "DOCUMENT",
            ),
            ModuleMockup(
              id: "9c9175d1-2ee8-4f82-a033-3c6ebba4a324",
              parentId: "ca621010-fd06-46c8-a509-f693d7197546",
              orderNumber: 81,
              name: "Bank Definition Card",
              displayName: "Bank Definition Card",
              url: "/bank-definition-card",
              icon: "/",
              type: "DOCUMENT",
            ),
          ],
        ),
      ],
    ),
    const ModuleMockup(
      id: "1e77de35-3532-4e44-8612-5f0c19c6a98f",
      parentId: null,
      orderNumber: 4,
      name: "Financial Management",
      displayName: "Financial Management",
      url: "/financial-management",
      icon:
          "<svg xmlns=\"http://www.w3.org/2000/svg\" width=\"18\" height=\"18\" viewBox=\"0 0 24 24\" fill=\"none\" stroke=\"currentColor\" stroke-width=\"2\" stroke-linecap=\"round\" stroke-linejoin=\"round\" class=\"lucide lucide-wallet-icon lucide-wallet\"><path d=\"M19 7V4a1 1 0 0 0-1-1H5a2 2 0 0 0 0 4h15a1 1 0 0 1 1 1v4h-3a2 2 0 0 0 0 4h3a1 1 0 0 0 1-1v-2a1 1 0 0 0-1-1\"/><path d=\"M3 5v14a2 2 0 0 0 2 2h15a1 1 0 0 0 1-1v-4\"/></svg>",
      type: "DOCUMENT",
      submenus: [
        ModuleMockup(
          id: "ca621010-fd06-46c8-a509-f693d7197546",
          parentId: "1e77de35-3532-4e44-8612-5f0c19c6a98f",
          orderNumber: 31,
          name: "Definition Cards",
          displayName: "Definition Cards",
          url: "/definition-cards",
          icon:
              "<svg xmlns=\"http://www.w3.org/2000/svg\" width=\"18\" height=\"18\" viewBox=\"0 0 24 24\" fill=\"none\" stroke=\"currentColor\" stroke-width=\"2\" stroke-linecap=\"round\" stroke-linejoin=\"round\" class=\"lucide lucide-id-card-icon lucide-id-card\"><path d=\"M16 10h2\"/><path d=\"M16 14h2\"/><path d=\"M6.17 15a3 3 0 0 1 5.66 0\"/><circle cx=\"9\" cy=\"11\" r=\"2\"/><rect x=\"2\" y=\"5\" width=\"20\" height=\"14\" rx=\"2\"/></svg>",
          type: "DOCUMENT",
          submenus: [
            ModuleMockup(
              id: "5948ecf1-de7b-4694-a221-47cd9092a3e7",
              parentId: "ca621010-fd06-46c8-a509-f693d7197546",
              orderNumber: 80,
              name: "Cash register Definition Card",
              displayName: "Cash register Definition Card",
              url: "/cash-register-definition-card",
              icon: "/",
              type: "DOCUMENT",
            ),
            ModuleMockup(
              id: "9c9175d1-2ee8-4f82-a033-3c6ebba4a324",
              parentId: "ca621010-fd06-46c8-a509-f693d7197546",
              orderNumber: 81,
              name: "Bank Definition Card",
              displayName: "Bank Definition Card",
              url: "/bank-definition-card",
              icon: "/",
              type: "DOCUMENT",
            ),
          ],
        ),
      ],
    ),
    const ModuleMockup(
      id: "1e77de35-3532-4e44-8612-5f0c19c6a98f",
      parentId: null,
      orderNumber: 4,
      name: "Financial Management",
      displayName: "Financial Management",
      url: "/financial-management",
      icon:
          "<svg xmlns=\"http://www.w3.org/2000/svg\" width=\"18\" height=\"18\" viewBox=\"0 0 24 24\" fill=\"none\" stroke=\"currentColor\" stroke-width=\"2\" stroke-linecap=\"round\" stroke-linejoin=\"round\" class=\"lucide lucide-wallet-icon lucide-wallet\"><path d=\"M19 7V4a1 1 0 0 0-1-1H5a2 2 0 0 0 0 4h15a1 1 0 0 1 1 1v4h-3a2 2 0 0 0 0 4h3a1 1 0 0 0 1-1v-2a1 1 0 0 0-1-1\"/><path d=\"M3 5v14a2 2 0 0 0 2 2h15a1 1 0 0 0 1-1v-4\"/></svg>",
      type: "DOCUMENT",
      submenus: [
        ModuleMockup(
          id: "ca621010-fd06-46c8-a509-f693d7197546",
          parentId: "1e77de35-3532-4e44-8612-5f0c19c6a98f",
          orderNumber: 31,
          name: "Definition Cards",
          displayName: "Definition Cards",
          url: "/definition-cards",
          icon:
              "<svg xmlns=\"http://www.w3.org/2000/svg\" width=\"18\" height=\"18\" viewBox=\"0 0 24 24\" fill=\"none\" stroke=\"currentColor\" stroke-width=\"2\" stroke-linecap=\"round\" stroke-linejoin=\"round\" class=\"lucide lucide-id-card-icon lucide-id-card\"><path d=\"M16 10h2\"/><path d=\"M16 14h2\"/><path d=\"M6.17 15a3 3 0 0 1 5.66 0\"/><circle cx=\"9\" cy=\"11\" r=\"2\"/><rect x=\"2\" y=\"5\" width=\"20\" height=\"14\" rx=\"2\"/></svg>",
          type: "DOCUMENT",
          submenus: [
            ModuleMockup(
              id: "5948ecf1-de7b-4694-a221-47cd9092a3e7",
              parentId: "ca621010-fd06-46c8-a509-f693d7197546",
              orderNumber: 80,
              name: "Cash register Definition Card",
              displayName: "Cash register Definition Card",
              url: "/cash-register-definition-card",
              icon: "/",
              type: "DOCUMENT",
            ),
            ModuleMockup(
              id: "9c9175d1-2ee8-4f82-a033-3c6ebba4a324",
              parentId: "ca621010-fd06-46c8-a509-f693d7197546",
              orderNumber: 81,
              name: "Bank Definition Card",
              displayName: "Bank Definition Card",
              url: "/bank-definition-card",
              icon: "/",
              type: "DOCUMENT",
            ),
          ],
        ),
      ],
    ),
    const ModuleMockup(
      id: "1e77de35-3532-4e44-8612-5f0c19c6a98f",
      parentId: null,
      orderNumber: 4,
      name: "Financial Management",
      displayName: "Financial Management",
      url: "/financial-management",
      icon:
          "<svg xmlns=\"http://www.w3.org/2000/svg\" width=\"18\" height=\"18\" viewBox=\"0 0 24 24\" fill=\"none\" stroke=\"currentColor\" stroke-width=\"2\" stroke-linecap=\"round\" stroke-linejoin=\"round\" class=\"lucide lucide-wallet-icon lucide-wallet\"><path d=\"M19 7V4a1 1 0 0 0-1-1H5a2 2 0 0 0 0 4h15a1 1 0 0 1 1 1v4h-3a2 2 0 0 0 0 4h3a1 1 0 0 0 1-1v-2a1 1 0 0 0-1-1\"/><path d=\"M3 5v14a2 2 0 0 0 2 2h15a1 1 0 0 0 1-1v-4\"/></svg>",
      type: "DOCUMENT",
      submenus: [
        ModuleMockup(
          id: "ca621010-fd06-46c8-a509-f693d7197546",
          parentId: "1e77de35-3532-4e44-8612-5f0c19c6a98f",
          orderNumber: 31,
          name: "Definition Cards",
          displayName: "Definition Cards",
          url: "/definition-cards",
          icon:
              "<svg xmlns=\"http://www.w3.org/2000/svg\" width=\"18\" height=\"18\" viewBox=\"0 0 24 24\" fill=\"none\" stroke=\"currentColor\" stroke-width=\"2\" stroke-linecap=\"round\" stroke-linejoin=\"round\" class=\"lucide lucide-id-card-icon lucide-id-card\"><path d=\"M16 10h2\"/><path d=\"M16 14h2\"/><path d=\"M6.17 15a3 3 0 0 1 5.66 0\"/><circle cx=\"9\" cy=\"11\" r=\"2\"/><rect x=\"2\" y=\"5\" width=\"20\" height=\"14\" rx=\"2\"/></svg>",
          type: "DOCUMENT",
          submenus: [
            ModuleMockup(
              id: "5948ecf1-de7b-4694-a221-47cd9092a3e7",
              parentId: "ca621010-fd06-46c8-a509-f693d7197546",
              orderNumber: 80,
              name: "Cash register Definition Card",
              displayName: "Cash register Definition Card",
              url: "/cash-register-definition-card",
              icon: "/",
              type: "DOCUMENT",
            ),
            ModuleMockup(
              id: "9c9175d1-2ee8-4f82-a033-3c6ebba4a324",
              parentId: "ca621010-fd06-46c8-a509-f693d7197546",
              orderNumber: 81,
              name: "Bank Definition Card",
              displayName: "Bank Definition Card",
              url: "/bank-definition-card",
              icon: "/",
              type: "DOCUMENT",
            ),
          ],
        ),
      ],
    ),
    const ModuleMockup(
      id: "1e77de35-3532-4e44-8612-5f0c19c6a98f",
      parentId: null,
      orderNumber: 4,
      name: "Financial Management",
      displayName: "Financial Management",
      url: "/financial-management",
      icon:
          "<svg xmlns=\"http://www.w3.org/2000/svg\" width=\"18\" height=\"18\" viewBox=\"0 0 24 24\" fill=\"none\" stroke=\"currentColor\" stroke-width=\"2\" stroke-linecap=\"round\" stroke-linejoin=\"round\" class=\"lucide lucide-wallet-icon lucide-wallet\"><path d=\"M19 7V4a1 1 0 0 0-1-1H5a2 2 0 0 0 0 4h15a1 1 0 0 1 1 1v4h-3a2 2 0 0 0 0 4h3a1 1 0 0 0 1-1v-2a1 1 0 0 0-1-1\"/><path d=\"M3 5v14a2 2 0 0 0 2 2h15a1 1 0 0 0 1-1v-4\"/></svg>",
      type: "DOCUMENT",
      submenus: [
        ModuleMockup(
          id: "ca621010-fd06-46c8-a509-f693d7197546",
          parentId: "1e77de35-3532-4e44-8612-5f0c19c6a98f",
          orderNumber: 31,
          name: "Definition Cards",
          displayName: "Definition Cards",
          url: "/definition-cards",
          icon:
              "<svg xmlns=\"http://www.w3.org/2000/svg\" width=\"18\" height=\"18\" viewBox=\"0 0 24 24\" fill=\"none\" stroke=\"currentColor\" stroke-width=\"2\" stroke-linecap=\"round\" stroke-linejoin=\"round\" class=\"lucide lucide-id-card-icon lucide-id-card\"><path d=\"M16 10h2\"/><path d=\"M16 14h2\"/><path d=\"M6.17 15a3 3 0 0 1 5.66 0\"/><circle cx=\"9\" cy=\"11\" r=\"2\"/><rect x=\"2\" y=\"5\" width=\"20\" height=\"14\" rx=\"2\"/></svg>",
          type: "DOCUMENT",
          submenus: [
            ModuleMockup(
              id: "5948ecf1-de7b-4694-a221-47cd9092a3e7",
              parentId: "ca621010-fd06-46c8-a509-f693d7197546",
              orderNumber: 80,
              name: "Cash register Definition Card",
              displayName: "Cash register Definition Card",
              url: "/cash-register-definition-card",
              icon: "/",
              type: "DOCUMENT",
            ),
            ModuleMockup(
              id: "9c9175d1-2ee8-4f82-a033-3c6ebba4a324",
              parentId: "ca621010-fd06-46c8-a509-f693d7197546",
              orderNumber: 81,
              name: "Bank Definition Card",
              displayName: "Bank Definition Card",
              url: "/bank-definition-card",
              icon: "/",
              type: "DOCUMENT",
            ),
          ],
        ),
      ],
    ),

    // Settings (простой элемент без подменю)
    // const ModuleMockup(
    //   id: "f9846e5d-4d07-44c2-911a-3ab29b305fd6",
    //   parentId: null,
    //   orderNumber: 15,
    //   name: "Settings",
    //   displayName: "Settings",
    //   url: "/settings",
    //   icon:
    //       "<svg xmlns=\"http://www.w3.org/2000/svg\" width=\"18\" height=\"18\" viewBox=\"0 0 24 24\" fill=\"none\" stroke=\"currentColor\" stroke-width=\"2\" stroke-linecap=\"round\" stroke-linejoin=\"round\" class=\"lucide lucide-settings-icon lucide-settings\"><path d=\"M12.22 2h-.44a2 2 0 0 0-2 2v.18a2 2 0 0 1-1 1.73l-.43.25a2 2 0 0 1-2 0l-.15-.08a2 2 0 0 0-2.73.73l-.22.38a2 2 0 0 0 .73 2.73l.15.1a2 2 0 0 1 1 1.72v.51a2 2 0 0 1-1 1.74l-.15.09a2 2 0 0 0-.73 2.73l.22.38a2 2 0 0 0 2.73.73l.15-.08a2 2 0 0 1 2 0l.43.25a2 2 0 0 1 1 1.73V20a2 2 0 0 0 2 2h.44a2 2 0 0 0 2-2v-.18a2 2 0 0 1 1-1.73l.43-.25a2 2 0 0 1 2 0l.15.08a2 2 0 0 0 2.73-.73l.22-.39a2 2 0 0 0-.73-2.73l-.15-.08a2 2 0 0 1-1-1.74v-.5a2 2 0 0 1 1-1.74l.15-.09a2 2 0 0 0 .73-2.73l-.22-.38a2 2 0 0 0-2.73-.73l-.15.08a2 2 0 0 1-2 0l-.43-.25a2 2 0 0 1-1-1.73V4a2 2 0 0 0-2-2z\"/><circle cx=\"12\" cy=\"12\" r=\"3\"/></svg>",
    //   type: "DOCUMENT",
    // ),

    // // CRM (простой элемент без подменю)
    // const ModuleMockup(
    //   id: "918dd1cb-57e0-4be0-a3b5-34671b2d5242",
    //   parentId: null,
    //   orderNumber: 13,
    //   name: "CRM",
    //   displayName: "CRM",
    //   url: "/crm",
    //   icon:
    //       "<svg xmlns=\"http://www.w3.org/2000/svg\" width=\"18\" height=\"18\" viewBox=\"0 0 24 24\" fill=\"none\" stroke=\"currentColor\" stroke-width=\"2\" stroke-linecap=\"round\" stroke-linejoin=\"round\" class=\"lucide lucide-message-circle-more-icon lucide-message-circle-more\"><path d=\"M7.9 20A9 9 0 1 0 4 16.1L2 22Z\"/><path d=\"M8 12h.01\"/><path d=\"M12 12h.01\"/><path d=\"M16 12h.01\"/></svg>",
    //   type: "DOCUMENT",
    // ),
  ];

  // Методы для работы с данными
  static List<ModuleMockup> getAllMenuItems() => menuItems;

  static List<ModuleMockup> getTopLevelMenuItems() {
    return menuItems.where((item) => item.parentId == null).toList();
  }

  static ModuleMockup? getMenuItemById(String id) {
    return _findMenuItemById(menuItems, id);
  }

  static ModuleMockup? _findMenuItemById(
    List<ModuleMockup> items,
    String id,
  ) {
    for (final item in items) {
      if (item.id == id) return item;

      final found = _findMenuItemById(item.submenus, id);
      if (found != null) return found;
    }
    return null;
  }

  static List<ModuleMockup> getMenuItemsByParentId(String parentId) {
    final parent = getMenuItemById(parentId);
    return parent?.submenus ?? [];
  }

  // Симуляция API ответа
  static Map<String, dynamic> getApiResponse() {
    return {
      "success": true,
      "data": menuItems.map((item) => item.toJson()).toList(),
      "message": "Modules fetched",
    };
  }

  // Пример использования фильтрации
  static List<ModuleMockup> searchMenuItems(String query) {
    return _searchInMenuItems(menuItems, query.toLowerCase());
  }

  static List<ModuleMockup> _searchInMenuItems(
    List<ModuleMockup> items,
    String query,
  ) {
    final List<ModuleMockup> results = [];

    for (final item in items) {
      if (item.name.toLowerCase().contains(query) ||
          item.displayName.toLowerCase().contains(query)) {
        results.add(item);
      }

      results.addAll(_searchInMenuItems(item.submenus, query));
    }

    return results;
  }
}

// Пример использования:
void main() {
  // Получить все элементы верхнего уровня
  final topLevel = NavigationMockup.getTopLevelMenuItems();
  print('Top level items: ${topLevel.length}');

  // Найти элемент по ID
  final stockManagement = NavigationMockup.getMenuItemById(
    "5e0ac3c2-5561-4c71-8b83-1d8bfa024b2f",
  );
  print('Stock Management submenus: ${stockManagement?.submenus.length}');

  // Поиск по названию
  final searchResults = NavigationMockup.searchMenuItems("definition");
  print('Search results for "definition": ${searchResults.length}');

  // Получить API ответ
  final apiResponse = NavigationMockup.getApiResponse();
  print('API Response success: ${apiResponse["success"]}');
}
