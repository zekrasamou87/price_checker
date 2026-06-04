// open the database

import 'package:get/get.dart';
import 'package:price_ckecker_app/lib/controller/checker_settings_controller.dart';
import 'package:price_ckecker_app/lib/core/class/statusdata.dart';
import 'package:price_ckecker_app/lib/core/class/statusrequest.dart';
import 'package:price_ckecker_app/lib/features/checker_settings/controller/loading_controller.dart';
import 'package:sqflite/sqflite.dart';

import '../../../controller/homescreen_controller.dart';
import '../../../features/settings/controller/settings_controller.dart';
import '../../model/itemmodel.dart';

class SqfliteCall {
  static HomeScreenControllerImp controller = Get.find();
  static SettingsController settingsController = Get.find();
  static LoadingController loadingController = Get.find();
  static List<ItemModel> items = [];
  static String dbName = 'items.db';
  static String tableName = 'item';
  static Database? database;
  static void createBatabaseAndTable() async {
    //   String databasePath = await getDatabasesPath();
    // String path = join(databasePath, dbName);
    database = await openDatabase(
      dbName,
      version: 1,
      onCreate: (Database db, int version) async {
        print('database created');
        // When creating the db, create the table
        await db
            .execute(
              'CREATE TABLE  $tableName(id INTEGER PRIMARY KEY, item TEXT, barcode TEXT, unit TEXT,price TEXT )',
            )
            .then((value) {
              print('table created');
            })
            .catchError((e) {
              print(e.toString());
            });
      },
      onOpen: (database) {
        print('database opened');
        //  getAllItems(database);
      },
    );
  }

  static Future insertData({required ItemModel model}) async {
    // Insert some records in a transaction
    if (loadingController.stop) return;
    await database!.transaction((txn) async {
      return await txn
          .rawInsert(
            'INSERT INTO $tableName( item ,barcode ,unit , price  ) VALUES("${model.Item}", "${model.Barcode}","${model.Unit}","${model.Price}")',
          )
          .then((value) {
            print('$value row inserted');
            loadingController.addIndex(value);

            print(loadingController.index);
            if (loadingController.index == loadingController.length - 1)
              loadingController.updateStatusRequest(StatusRequest.success);
          })
          .catchError((e) {
            print(e.toString());
          });
    });
  }

  static String? itemName;
  //List<Map<String, dynamic>> newTask = [];
  static getData() async {
    if (database != null)
      return await database!
          .rawQuery('SELECT * FROM $tableName')
          .then((value) {
            for (int i = 0; i < value.length; i++) {
              ItemModel item = ItemModel();
              item.Item = value[i]["item"] as String?;
              item.Price = value[i]["price"] as String?;
              item.Unit = value[i]["unit"] as String?;
              items.add(item);

              print(i.toString());
              print(value[i]["price"]);
            }
          })
          .catchError((e) {
            print(e.toString());
          });
  }

  static Future getAllItems() async {
    if (database != null)
      return await database!
          .rawQuery('SELECT * FROM $tableName ')
          .then((value) {
            // print(value);
            // newTask = value;
            if (value.isNotEmpty) {
              for (int i = 0; i < value.length; i++) {
                ItemModel item = ItemModel();
                item.Item = value[i]["item"] as String?;
                item.Price = value[i]["price"] as String?;
                item.Unit = value[i]["unit"] as String?;

                controller.itemsList!.add(item);
              }
            }
            // ItemModel item = ItemModel();
            // controller.setItemNameAndPriceAndUnit();
            //  print(value[0]["item"] as String?);

            //   print('tasks : ${controller.newTask}');
          })
          .catchError((e) {
            print(e.toString());
          });
  }

  static getItemByBarcode(Database database, String barcode) async {
    return await database
        .rawQuery('SELECT * FROM $tableName WHERE barcode ="$barcode" ')
        .then((value) {
          // print(value);
          // newTask = value;
          if (value.isNotEmpty) {
            ItemModel item = ItemModel();
            item.Item = value[0]["item"] as String?;
            item.Price = value[0]["price"] as String?;
            item.Unit = value[0]["unit"] as String?;

            controller.setItemNameAndPriceAndUnit(item);

            controller.updateDataStatus(StatusData.success);
          } else {
            ItemModel item = ItemModel();
            item.Item = "";
            item.Price = null;
            item.Unit = "";

            controller.setItemNameAndPriceAndUnit(item);
            controller.updateDataStatus(StatusData.fail);
          }

          // ItemModel item = ItemModel();
          // controller.setItemNameAndPriceAndUnit();
          //  print(value[0]["item"] as String?);

          //   print('tasks : ${controller.newTask}');
        })
        .catchError((e) {
          print(e.toString());
        });
  }

  static Future deleteData(int id) async {
    return await database!
        .rawDelete('DELETE FROM ${tableName} WHERE id =?', [id])
        .then((value) {
          print('$value deleted');
        })
        .catchError((e) {
          print(e.toString());
        });
  }

  static Future deleteAllData() async {
    if (database != null)
      return await database!
          .rawDelete('DELETE  FROM  ${tableName}')
          .then((value) {
            print('all data deleted');
          })
          .catchError((e) {
            print(e.toString());
          });
  }

  static Future updateData({required ItemModel model, required int id}) async {
    return await database!
        .rawUpdate(
          'UPDATE $tableName SET item = ? , barcode = ? , unit = ? ,price= ? ',
          [model.Item, model.Barcode, model.Unit, model.Price, id],
        )
        .then((value) {
          print('$value updated');
        })
        .catchError((e) {
          print(e.toString());
        });
  }
}
