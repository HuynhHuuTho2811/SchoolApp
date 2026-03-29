import 'package:flutter/material.dart';
import 'package:school_app/demo/models/user.dart';
import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';
import '../constants/icons.dart';
import './ex_category.dart';
import './expense.dart';


class DatabaseProvider with ChangeNotifier {
  final Map<String, String> _users = {
    'admin': '1234', // Tài khoản mặc định: username: admin, password: 1234
  };

  Future<bool> login(String username, String password) async {
    await Future.delayed(const Duration(seconds: 1)); // Giả lập thời gian xử lý
    return _users[username] == password;
  }

  Future<bool> register(String username, String password) async {
    if (_users.containsKey(username)) {
      return false; // Username đã tồn tại
    }
    _users[username] = password;
    notifyListeners();
    return true;
  }

  String _searchText = '';

  String get searchText => _searchText;

  set searchText(String value) {
    _searchText = value;
    notifyListeners();
  }

  List<ExpenseCategory> _categories = [];

  List<ExpenseCategory> get categories => _categories;

  List<Expense> _expenses = [];

  List<Expense> get expenses {
    return _searchText != ''
        ? _expenses
        .where((e) =>
        e.title.toLowerCase().contains(_searchText.toLowerCase()))
        .toList()
        : _expenses;
  }

  Database? _database;

  Future<Database> get database async {
    if (_database != null) return _database!;
    final dbDirectory = await getDatabasesPath();
    // database name
    const dbName = 'expense_tc.db';
    // full path
    final path = join(dbDirectory, dbName);

    _database = await openDatabase(
      path,
      version: 1,
      onCreate: _createDb,
    );

    return _database!;
  }

  // _createDb function
  static const cTable = 'categoryTable';
  static const eTable = 'expenseTable';
  static const Table = 'userTable';

  Future<void> _createDb(Database db, int version) async {
    await db.transaction((txn) async {
      // category table
      await txn.execute('''CREATE TABLE $cTable(
        title TEXT,
        entries INTEGER,
        totalAmount TEXT
      )''');
      // expense table
      await txn.execute('''CREATE TABLE $eTable(
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        title TEXT,
        amount TEXT,
        date TEXT,
        category TEXT
      )''');


      await db.execute('''CREATE TABLE userTable (
      id INTEGER PRIMARY KEY AUTOINCREMENT,
      username TEXT UNIQUE,
      password TEXT
    )''');


      for (int i = 0; i < icons.length; i++) {
        await txn.insert(cTable, {
          'title': icons.keys.toList()[i],
          'entries': 0,
          'totalAmount': (0.0).toString(),
        });
      }
    });
  }

  Future<List<ExpenseCategory>> fetchCategories() async {
    final db = await database;
    return await db.transaction((txn) async {
      return await txn.query(cTable).then((data) {
        final converted = List<Map<String, dynamic>>.from(data);
        List<ExpenseCategory> nList = List.generate(converted.length,
                (index) => ExpenseCategory.fromString(converted[index]));
        _categories = nList;
        return _categories;
      });
    });
  }

  // Hàm kiểm tra người dùng đã tồn tại trong cơ sở dữ liệu chưa
  Future<bool> checkUserExists(String username) async {
    final db = await database;
    final result = await db.query(
      'userTable',
      where: 'username = ?',
      whereArgs: [username],
    );
    return result.isNotEmpty;
  }

  // Hàm thêm người dùng vào cơ sở dữ liệu
  Future<void> addUser(String username, String password) async {
    final db = await database;
    await db.insert(
      'userTable',
      {'username': username, 'password': password},
      conflictAlgorithm: ConflictAlgorithm.replace,
    );
  }

  // Hàm đăng nhập người dùng
  Future<User?> loginUser(String username, String password) async {
    final db = await database;
    final result = await db.query(
      'userTable',
      where: 'username = ? AND password = ?',
      whereArgs: [username, password],
    );

    if (result.isNotEmpty) {
      return User.fromMap(result.first); // Trả về đối tượng User
    }
    return null;
  }

  // Hàm để lấy danh sách tất cả người dùng
  Future<List<User>> getUsers() async {
    final db = await database;
    final result = await db.query('userTable');
    return result.map((userData) => User.fromMap(userData)).toList();
  }


  Future<void> updateCategory(String category,
      int nEntries,
      double nTotalAmount,) async {
    final db = await database;
    await db.transaction((txn) async {
      await txn
          .update(
        cTable,
        {
          'entries': nEntries,
          'totalAmount': nTotalAmount.toString(),
        },
        where: 'title == ?',
        whereArgs: [category],
      )
          .then((_) {
        var file =
        _categories.firstWhere((element) => element.title == category);
        file.entries = nEntries;
        file.totalAmount = nTotalAmount;
        notifyListeners();
      });
    });
  }

  Future<void> addNewCategories() async {
    final db = await database;
    await db.transaction((txn) async {
      // Duyệt qua danh mục mới và thêm vào cơ sở dữ liệu
      for (String category in icons.keys) {
        await txn.insert(
          cTable,
          {
            'title': category,
            'entries': 0,
            'totalAmount': '0.0',
          },
          conflictAlgorithm: ConflictAlgorithm
              .replace, // Nếu có sự thay đổi, cập nhật
        );
      }
    });
  }


  Future<void> addExpense(Expense exp) async {
    final db = await database;
    await db.transaction((txn) async {
      await txn
          .insert(
        eTable,
        exp.toMap(),
        conflictAlgorithm: ConflictAlgorithm.replace,
      )
          .then((generatedId) {
        final file = Expense(
            id: generatedId,
            title: exp.title,
            amount: exp.amount,
            date: exp.date,
            category: exp.category);


        _expenses.add(file);
        notifyListeners();
        var ex = findCategory(exp.category);

        updateCategory(
            exp.category, ex.entries + 1, ex.totalAmount + exp.amount);
      });
    });
  }

  Future<void> deleteExpense(int expId, String category, double amount) async {
    final db = await database;
    await db.transaction((txn) async {
      await txn.delete(eTable, where: 'id == ?', whereArgs: [expId]).then((_) {
        _expenses.removeWhere((element) => element.id == expId);
        notifyListeners();

        var ex = findCategory(category);
        updateCategory(category, ex.entries - 1, ex.totalAmount - amount);
      });
    });
  }

  Future<List<Expense>> fetchExpenses(String category) async {
    final db = await database;
    return await db.transaction((txn) async {
      return await txn.query(eTable,
          where: 'category == ?', whereArgs: [category]).then((data) {
        final converted = List<Map<String, dynamic>>.from(data);
        //
        List<Expense> nList = List.generate(
            converted.length, (index) => Expense.fromString(converted[index]));
        _expenses = nList;
        return _expenses;
      });
    });
  }

  Future<List<Expense>> fetchAllExpenses() async {
    final db = await database;
    return await db.transaction((txn) async {
      return await txn.query(eTable).then((data) {
        final converted = List<Map<String, dynamic>>.from(data);
        List<Expense> nList = List.generate(
            converted.length, (index) => Expense.fromString(converted[index]));
        _expenses = nList;
        return _expenses;
      });
    });
  }

  ExpenseCategory findCategory(String title) {
    return _categories.firstWhere((element) => element.title == title);
  }

  Map<String, dynamic> calculateEntriesAndAmount(String category) {
    double total = 0.0;
    var list = _expenses.where((element) => element.category == category);
    for (final i in list) {
      total += i.amount;
    }
    return {'entries': list.length, 'totalAmount': total};
  }

  double calculateTotalExpenses() {
    return _categories.fold(
        0.0, (previousValue, element) => previousValue + element.totalAmount);
  }

  List<Map<String, dynamic>> calculateWeekExpenses() {
    List<Map<String, dynamic>> data = [];

    for (int i = 0; i < 7; i++) {
      double total = 0.0;
      final weekDay = DateTime.now().subtract(Duration(days: i));
      for (int j = 0; j < _expenses.length; j++) {
        if (_expenses[j].date.year == weekDay.year &&
            _expenses[j].date.month == weekDay.month &&
            _expenses[j].date.day == weekDay.day) {
          total += _expenses[j].amount;
        }
      }

      data.add({'day': weekDay, 'amount': total});
    }

    return data;
  }


}





