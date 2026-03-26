import 'package:vaps_erp/features/modules/mockup/mockup.dart';

class MenuSearchService {
  // Метод 1: Поиск только среди конечных элементов (leaf nodes)
  static List<ModuleMockup> searchLeafNodes(
    List<ModuleMockup> menuItems,
    String query,
  ) {
    List<ModuleMockup> results = [];

    for (final item in menuItems) {
      if (item.isLeaf) {
        // Это конечный элемент - проверяем совпадение
        if (_matchesQuery(item, query)) {
          results.add(item);
        }
      } else {
        // Это не конечный элемент - ищем в его подменю
        results.addAll(searchLeafNodes(item.submenus, query));
      }
    }

    return results;
  }

  // Метод 2: Поиск только в последнем уровне вложенности
  static List<ModuleMockup> searchDeepestLevel(
    List<ModuleMockup> menuItems,
    String query,
  ) {
    final deepestLevel = _getDeepestLevel(menuItems);
    return _searchAtLevel(menuItems, query, deepestLevel, 0);
  }

  // Метод 3: Поиск с возвратом полного пути до конечного элемента
  static List<MenuPath> searchLeafNodesWithPath(
    List<ModuleMockup> menuItems,
    String query,
  ) {
    List<MenuPath> results = [];
    _searchLeafNodesWithPathRecursive(menuItems, query, [], results);
    return results;
  }

  // Метод 4: Поиск только среди элементов без дочерних
  static List<ModuleMockup> searchOnlyChildless(
    List<ModuleMockup> menuItems,
    String query,
  ) {
    return _getAllLeafNodes(
      menuItems,
    ).where((item) => _matchesQuery(item, query)).toList();
  }

  // Метод 5: Поиск с группировкой по родительским элементам
  static Map<ModuleMockup?, List<ModuleMockup>> searchLeafNodesGrouped(
    List<ModuleMockup> menuItems,
    String query,
  ) {
    Map<ModuleMockup?, List<ModuleMockup>> grouped = {};
    _searchLeafNodesGroupedRecursive(menuItems, query, null, grouped);
    return grouped;
  }

  // НОВЫЕ МЕТОДЫ: Поиск с отображением родительских групп

  /// Метод 6: Поиск конечных элементов с информацией о родительской группе
  /// Возвращает результаты поиска с названием родительской группы
  static List<SearchResultWithParent> searchLeafNodesWithParentInfo(
    List<ModuleMockup> menuItems,
    String query,
  ) {
    List<SearchResultWithParent> results = [];
    _searchLeafNodesWithParentInfoRecursive(menuItems, query, null, results);
    return results;
  }

  /// Метод 7: Поиск конечных элементов с полной иерархией родителей
  /// Возвращает результаты с полным путем родительских групп
  static List<SearchResultWithHierarchy> searchLeafNodesWithHierarchy(
    List<ModuleMockup> menuItems,
    String query,
  ) {
    List<SearchResultWithHierarchy> results = [];
    _searchLeafNodesWithHierarchyRecursive(menuItems, query, [], results);
    return results;
  }

  /// Метод 8: Поиск с группировкой по родительским элементам с breadcrumb
  /// Группирует результаты по родителям и показывает полный путь к родителю
  static Map<String, GroupedSearchResult> searchLeafNodesGroupedWithBreadcrumb(
    List<ModuleMockup> menuItems,
    String query,
  ) {
    Map<String, GroupedSearchResult> grouped = {};
    _searchLeafNodesGroupedWithBreadcrumbRecursive(
      menuItems,
      query,
      [],
      grouped,
    );
    return grouped;
  }

  /// Метод 9: Комбинированный поиск - по элементу и по родительской группе
  /// Ищет как по названию конечного элемента, так и по названию родительских групп
  static List<SearchResultWithParent> searchLeafNodesAndParents(
    List<ModuleMockup> menuItems,
    String query,
  ) {
    List<SearchResultWithParent> results = [];
    _searchLeafNodesAndParentsRecursive(menuItems, query, null, [], results);
    return results;
  }

  /// Метод 10: Поиск последних элементов с фильтрацией по родительской группе
  /// Позволяет искать конечные элементы, фильтруя их по названию родительской группы
  static List<SearchResultWithParent> searchLeafNodesByParentGroup(
    List<ModuleMockup> menuItems,
    String itemQuery,
    String? parentGroupQuery,
  ) {
    List<SearchResultWithParent> results = [];
    _searchLeafNodesByParentGroupRecursive(
      menuItems,
      itemQuery,
      parentGroupQuery,
      null,
      [],
      results,
    );
    return results;
  }

  // Методы получения элементов без поиска

  /// Получает все конечные элементы (leaf nodes) из структуры меню
  /// Возвращает плоский список всех элементов без дочерних элементов
  static List<ModuleMockup> getAllLeafNodes(List<ModuleMockup> menuItems) {
    return _getAllLeafNodes(menuItems);
  }

  /// Получает все элементы на указанном уровне вложенности
  /// [level] - уровень вложенности (0 - корневой уровень)
  static List<ModuleMockup> getItemsAtLevel(
    List<ModuleMockup> menuItems,
    int level,
  ) {
    return _getItemsAtLevel(menuItems, level, 0);
  }

  /// Получает все элементы самого глубокого уровня
  /// Возвращает элементы, находящиеся на максимальной глубине
  static List<ModuleMockup> getDeepestLevelItems(
    List<ModuleMockup> menuItems,
  ) {
    final deepestLevel = _getDeepestLevel(menuItems);
    return _getItemsAtLevel(menuItems, deepestLevel, 0);
  }

  /// Получает все родительские элементы (элементы с дочерними)
  /// Возвращает плоский список всех элементов, имеющих подменю
  static List<ModuleMockup> getAllParentNodes(List<ModuleMockup> menuItems) {
    List<ModuleMockup> parentNodes = [];

    for (final item in menuItems) {
      if (item.hasChildren) {
        parentNodes.add(item);
        parentNodes.addAll(getAllParentNodes(item.submenus));
      }
    }

    return parentNodes;
  }

  /// Получает все элементы корневого уровня
  /// Возвращает только элементы первого уровня иерархии
  static List<ModuleMockup> getRootLevelItems(List<ModuleMockup> menuItems) {
    return menuItems;
  }

  /// Получает элементы, сгруппированные по уровням
  /// Возвращает карту, где ключ - уровень, значение - список элементов на этом уровне
  static Map<int, List<ModuleMockup>> getItemsGroupedByLevel(
    List<ModuleMockup> menuItems,
  ) {
    Map<int, List<ModuleMockup>> grouped = {};
    _groupItemsByLevel(menuItems, 0, grouped);
    return grouped;
  }

  /// Получает все пути до конечных элементов
  /// Возвращает список всех возможных путей в дереве меню
  static List<MenuPath> getAllLeafPaths(List<ModuleMockup> menuItems) {
    List<MenuPath> paths = [];
    _getAllLeafPathsRecursive(menuItems, [], paths);
    return paths;
  }

  /// Получает элементы, сгруппированные по их родителям
  /// Возвращает карту, где ключ - родительский элемент, значение - его дочерние элементы
  static Map<ModuleMockup?, List<ModuleMockup>> getItemsGroupedByParent(
    List<ModuleMockup> menuItems,
  ) {
    Map<ModuleMockup?, List<ModuleMockup>> grouped = {};
    _groupItemsByParent(menuItems, null, grouped);
    return grouped;
  }

  /// Получает максимальную глубину дерева меню
  /// Возвращает количество уровней в самой глубокой ветке
  static int getMaxDepth(List<ModuleMockup> menuItems) {
    return _getDeepestLevel(menuItems) + 1;
  }

  /// Получает общее количество всех элементов в дереве
  /// Подсчитывает все элементы на всех уровнях
  static int getTotalItemsCount(List<ModuleMockup> menuItems) {
    int count = menuItems.length;
    for (final item in menuItems) {
      if (item.hasChildren) {
        count += getTotalItemsCount(item.submenus);
      }
    }
    return count;
  }

  /// Получает статистику по структуре меню
  /// Возвращает объект с различными метриками дерева меню
  static MenuStats getMenuStats(List<ModuleMockup> menuItems) {
    final totalItems = getTotalItemsCount(menuItems);
    final leafNodes = getAllLeafNodes(menuItems);
    final parentNodes = getAllParentNodes(menuItems);
    final maxDepth = getMaxDepth(menuItems);
    final itemsByLevel = getItemsGroupedByLevel(menuItems);

    return MenuStats(
      totalItems: totalItems,
      leafNodesCount: leafNodes.length,
      parentNodesCount: parentNodes.length,
      maxDepth: maxDepth,
      levelCounts: itemsByLevel.map(
        (level, items) => MapEntry(level, items.length),
      ),
    );
  }

  // Вспомогательные методы для новых поисковых функций

  /// Рекурсивный поиск конечных элементов с информацией о родителе
  static void _searchLeafNodesWithParentInfoRecursive(
    List<ModuleMockup> menuItems,
    String query,
    ModuleMockup? parent,
    List<SearchResultWithParent> results,
  ) {
    for (final item in menuItems) {
      if (item.isLeaf) {
        if (_matchesQuery(item, query)) {
          results.add(
            SearchResultWithParent(
              item: item,
              parent: parent,
              parentName: parent?.displayName,
            ),
          );
        }
      } else {
        _searchLeafNodesWithParentInfoRecursive(
          item.submenus,
          query,
          item,
          results,
        );
      }
    }
  }

  /// Рекурсивный поиск конечных элементов с полной иерархией
  static void _searchLeafNodesWithHierarchyRecursive(
    List<ModuleMockup> menuItems,
    String query,
    List<ModuleMockup> currentPath,
    List<SearchResultWithHierarchy> results,
  ) {
    for (final item in menuItems) {
      final newPath = [...currentPath, item];

      if (item.isLeaf) {
        if (_matchesQuery(item, query)) {
          final parentPath = newPath.length > 1
              ? newPath.sublist(0, newPath.length - 1)
              : <ModuleMockup>[];
          results.add(
            SearchResultWithHierarchy(
              item: item,
              parentHierarchy: parentPath,
              breadcrumb: newPath.map((e) => e.displayName).join(' » '),
            ),
          );
        }
      } else {
        _searchLeafNodesWithHierarchyRecursive(
          item.submenus,
          query,
          newPath,
          results,
        );
      }
    }
  }

  /// Рекурсивный поиск с группировкой по breadcrumb
  static void _searchLeafNodesGroupedWithBreadcrumbRecursive(
    List<ModuleMockup> menuItems,
    String query,
    List<ModuleMockup> currentPath,
    Map<String, GroupedSearchResult> grouped,
  ) {
    for (final item in menuItems) {
      final newPath = [...currentPath, item];

      if (item.isLeaf) {
        if (_matchesQuery(item, query)) {
          final parentPath = newPath.length > 1
              ? newPath.sublist(0, newPath.length - 1)
              : <ModuleMockup>[];
          final breadcrumb = parentPath.isEmpty
              ? 'Root'
              : parentPath.map((e) => e.displayName).join(' > ');

          grouped[breadcrumb] ??= GroupedSearchResult(
            groupName: breadcrumb,
            parentHierarchy: parentPath,
            items: [],
          );
          grouped[breadcrumb]!.items.add(item);
        }
      } else {
        _searchLeafNodesGroupedWithBreadcrumbRecursive(
          item.submenus,
          query,
          newPath,
          grouped,
        );
      }
    }
  }

  /// Рекурсивный комбинированный поиск по элементу и родителям
  static void _searchLeafNodesAndParentsRecursive(
    List<ModuleMockup> menuItems,
    String query,
    ModuleMockup? parent,
    List<ModuleMockup> currentPath,
    List<SearchResultWithParent> results,
  ) {
    for (final item in menuItems) {
      final newPath = [...currentPath, item];

      if (item.isLeaf) {
        // Проверяем совпадение по названию элемента
        bool itemMatches = _matchesQuery(item, query);

        // Проверяем совпадение по названиям родительских элементов
        bool parentMatches = currentPath.any(
          (parent) => _matchesQuery(parent, query),
        );

        if (itemMatches || parentMatches) {
          results.add(
            SearchResultWithParent(
              item: item,
              parent: parent,
              parentName: parent?.displayName,
              matchedInParent: parentMatches && !itemMatches,
            ),
          );
        }
      } else {
        _searchLeafNodesAndParentsRecursive(
          item.submenus,
          query,
          item,
          newPath,
          results,
        );
      }
    }
  }

  /// Рекурсивный поиск с фильтрацией по родительской группе
  static void _searchLeafNodesByParentGroupRecursive(
    List<ModuleMockup> menuItems,
    String itemQuery,
    String? parentGroupQuery,
    ModuleMockup? parent,
    List<ModuleMockup> currentPath,
    List<SearchResultWithParent> results,
  ) {
    for (final item in menuItems) {
      final newPath = [...currentPath, item];

      if (item.isLeaf) {
        if (_matchesQuery(item, itemQuery)) {
          // Если задан фильтр по родительской группе
          if (parentGroupQuery != null && parentGroupQuery.isNotEmpty) {
            // Проверяем, соответствует ли хотя бы один родитель фильтру
            bool parentGroupMatches = currentPath.any(
              (parent) => _matchesQuery(parent, parentGroupQuery),
            );

            if (parentGroupMatches) {
              results.add(
                SearchResultWithParent(
                  item: item,
                  parent: parent,
                  parentName: parent?.displayName,
                ),
              );
            }
          } else {
            // Если фильтр по родительской группе не задан
            results.add(
              SearchResultWithParent(
                item: item,
                parent: parent,
                parentName: parent?.displayName,
              ),
            );
          }
        }
      } else {
        _searchLeafNodesByParentGroupRecursive(
          item.submenus,
          itemQuery,
          parentGroupQuery,
          item,
          newPath,
          results,
        );
      }
    }
  }

  // Существующие вспомогательные методы

  /// Получает элементы на указанном уровне вложенности
  /// [targetLevel] - целевой уровень для получения элементов
  /// [currentLevel] - текущий уровень в рекурсии
  static List<ModuleMockup> _getItemsAtLevel(
    List<ModuleMockup> menuItems,
    int targetLevel,
    int currentLevel,
  ) {
    List<ModuleMockup> results = [];

    for (final item in menuItems) {
      if (currentLevel == targetLevel) {
        results.add(item);
      } else if (item.hasChildren && currentLevel < targetLevel) {
        results.addAll(
          _getItemsAtLevel(item.submenus, targetLevel, currentLevel + 1),
        );
      }
    }

    return results;
  }

  /// Группирует элементы по уровням вложенности
  /// [currentLevel] - текущий уровень в рекурсии
  /// [grouped] - карта для накопления результатов группировки
  static void _groupItemsByLevel(
    List<ModuleMockup> menuItems,
    int currentLevel,
    Map<int, List<ModuleMockup>> grouped,
  ) {
    for (final item in menuItems) {
      grouped[currentLevel] ??= [];
      grouped[currentLevel]!.add(item);

      if (item.hasChildren) {
        _groupItemsByLevel(item.submenus, currentLevel + 1, grouped);
      }
    }
  }

  /// Рекурсивно собирает все пути до конечных элементов
  /// [currentPath] - текущий путь от корня
  /// [paths] - накопитель всех найденных путей
  static void _getAllLeafPathsRecursive(
    List<ModuleMockup> menuItems,
    List<ModuleMockup> currentPath,
    List<MenuPath> paths,
  ) {
    for (final item in menuItems) {
      final newPath = [...currentPath, item];

      if (item.isLeaf) {
        paths.add(MenuPath(path: newPath, leafNode: item));
      } else {
        _getAllLeafPathsRecursive(item.submenus, newPath, paths);
      }
    }
  }

  /// Группирует элементы по их родительским элементам
  /// [parent] - текущий родительский элемент
  /// [grouped] - карта для накопления результатов группировки
  static void _groupItemsByParent(
    List<ModuleMockup> menuItems,
    ModuleMockup? parent,
    Map<ModuleMockup?, List<ModuleMockup>> grouped,
  ) {
    grouped[parent] = menuItems;

    for (final item in menuItems) {
      if (item.hasChildren) {
        _groupItemsByParent(item.submenus, item, grouped);
      }
    }
  }

  /// Проверяет, соответствует ли элемент меню поисковому запросу
  /// Поиск выполняется по полям: name, displayName, url (без учета регистра)
  static bool _matchesQuery(ModuleMockup item, String query) {
    final lowerQuery = query.toLowerCase();
    return item.name.toLowerCase().contains(lowerQuery) ||
        item.displayName.toLowerCase().contains(lowerQuery) ||
        item.url.toLowerCase().contains(lowerQuery);
  }

  /// Определяет максимальную глубину вложенности в дереве меню
  /// Возвращает уровень самого глубокого элемента (начиная с 0)
  static int _getDeepestLevel(List<ModuleMockup> menuItems) {
    int maxLevel = 0;
    for (final item in menuItems) {
      if (item.hasChildren) {
        final childLevel = _getDeepestLevel(item.submenus) + 1;
        maxLevel = maxLevel > childLevel ? maxLevel : childLevel;
      }
    }
    return maxLevel;
  }

  /// Выполняет поиск элементов только на указанном уровне вложенности
  /// [targetLevel] - целевой уровень для поиска
  /// [currentLevel] - текущий уровень в рекурсии
  static List<ModuleMockup> _searchAtLevel(
    List<ModuleMockup> menuItems,
    String query,
    int targetLevel,
    int currentLevel,
  ) {
    List<ModuleMockup> results = [];

    for (final item in menuItems) {
      if (currentLevel == targetLevel && _matchesQuery(item, query)) {
        results.add(item);
      } else if (item.hasChildren && currentLevel < targetLevel) {
        results.addAll(
          _searchAtLevel(item.submenus, query, targetLevel, currentLevel + 1),
        );
      }
    }

    return results;
  }

  /// Рекурсивно ищет конечные элементы с сохранением полного пути
  /// [currentPath] - текущий путь от корня до обрабатываемого элемента
  /// [results] - накопитель результатов поиска
  static void _searchLeafNodesWithPathRecursive(
    List<ModuleMockup> menuItems,
    String query,
    List<ModuleMockup> currentPath,
    List<MenuPath> results,
  ) {
    for (final item in menuItems) {
      final newPath = [...currentPath, item];

      if (item.isLeaf) {
        if (_matchesQuery(item, query)) {
          results.add(MenuPath(path: newPath, leafNode: item));
        }
      } else {
        _searchLeafNodesWithPathRecursive(
          item.submenus,
          query,
          newPath,
          results,
        );
      }
    }
  }

  /// Собирает все конечные элементы (leaf nodes) из дерева меню
  /// Возвращает плоский список всех элементов без дочерних элементов
  static List<ModuleMockup> _getAllLeafNodes(List<ModuleMockup> menuItems) {
    List<ModuleMockup> leafNodes = [];

    for (final item in menuItems) {
      if (item.isLeaf) {
        leafNodes.add(item);
      } else {
        leafNodes.addAll(_getAllLeafNodes(item.submenus));
      }
    }

    return leafNodes;
  }

  /// Рекурсивно ищет конечные элементы и группирует их по родительским элементам
  /// [parent] - текущий родительский элемент (null для элементов корневого уровня)
  /// [grouped] - карта для группировки результатов по родителям
  static void _searchLeafNodesGroupedRecursive(
    List<ModuleMockup> menuItems,
    String query,
    ModuleMockup? parent,
    Map<ModuleMockup?, List<ModuleMockup>> grouped,
  ) {
    for (final item in menuItems) {
      if (item.isLeaf) {
        if (_matchesQuery(item, query)) {
          grouped[parent] ??= [];
          grouped[parent]!.add(item);
        }
      } else {
        _searchLeafNodesGroupedRecursive(item.submenus, query, item, grouped);
      }
    }
  }
}

// Новые классы для расширенных результатов поиска

/// Класс для результата поиска с информацией о родительском элементе
class SearchResultWithParent {
  final ModuleMockup item;
  final ModuleMockup? parent;
  final String? parentName;
  final bool matchedInParent;

  SearchResultWithParent({
    required this.item,
    this.parent,
    this.parentName,
    this.matchedInParent = false,
  });
}

/// Класс для результата поиска с полной иерархией родителей
class SearchResultWithHierarchy {
  final ModuleMockup item;
  final List<ModuleMockup> parentHierarchy;
  final String breadcrumb;

  SearchResultWithHierarchy({
    required this.item,
    required this.parentHierarchy,
    required this.breadcrumb,
  });

  /// Возвращает непосредственного родителя
  ModuleMockup? get immediateParent =>
      parentHierarchy.isNotEmpty ? parentHierarchy.last : null;

  /// Возвращает корневой элемент иерархии
  ModuleMockup? get rootParent =>
      parentHierarchy.isNotEmpty ? parentHierarchy.first : null;

  /// Возвращает глубину элемента в иерархии
  int get depth => parentHierarchy.length + 1;
}

/// Класс для сгруппированных результатов поиска
class GroupedSearchResult {
  final String groupName;
  final List<ModuleMockup> parentHierarchy;
  final List<ModuleMockup> items;

  GroupedSearchResult({
    required this.groupName,
    required this.parentHierarchy,
    required this.items,
  });

  /// Возвращает количество найденных элементов в группе
  int get itemCount => items.length;

  /// Возвращает список названий найденных элементов
  List<String> get itemNames => items.map((item) => item.displayName).toList();
}

// Существующие классы

/// Класс для хранения статистики меню
class MenuStats {
  final int totalItems;
  final int leafNodesCount;
  final int parentNodesCount;
  final int maxDepth;
  final Map<int, int> levelCounts;

  MenuStats({
    required this.totalItems,
    required this.leafNodesCount,
    required this.parentNodesCount,
    required this.maxDepth,
    required this.levelCounts,
  });

  /// Возвращает среднее количество элементов на уровень
  double get averageItemsPerLevel => totalItems / maxDepth;

  /// Возвращает процент конечных элементов от общего количества
  double get leafNodesPercentage => (leafNodesCount / totalItems) * 100;

  /// Возвращает процент родительских элементов от общего количества
  double get parentNodesPercentage => (parentNodesCount / totalItems) * 100;

  @override
  String toString() {
    return 'MenuStats(total: $totalItems, leafs: $leafNodesCount, parents: $parentNodesCount, depth: $maxDepth)';
  }
}

/// Класс для хранения пути к элементу
class MenuPath {
  final List<ModuleMockup> path;
  final ModuleMockup leafNode;

  MenuPath({required this.path, required this.leafNode});

  /// Возвращает строку навигационных крошек (breadcrumb) для пути к элементу
  String get breadcrumb => path.map((item) => item.displayName).join(' » ');

  /// Возвращает строку навигационных крошек (breadcrumb) для пути к элементу кроме последнего
  String get parentBreadcrumb => path.length <= 1
      ? ''
      : path.take(path.length - 1).map((item) => item.displayName).join(' » ');

  /// Возвращает родительский элемент для конечного узла (если есть)
  ModuleMockup? get parent => path.length > 1 ? path[path.length - 2] : null;

  /// Возвращает глубину элемента в дереве меню
  int get depth => path.length;
}
