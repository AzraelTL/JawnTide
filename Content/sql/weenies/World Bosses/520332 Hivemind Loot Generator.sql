DELETE FROM `weenie` WHERE `class_Id` = 520332;

INSERT INTO `weenie` (`class_Id`, `class_Name`, `type`, `last_Modified`)
VALUES (520332, 'ace520332-hivemindstingergen', 1, '2026-12-11 00:00:00') /* Generic */;

INSERT INTO `weenie_properties_int` (`object_Id`, `type`, `value`)
VALUES (520332,  81,         33) /* MaxGeneratedObjects */
     , (520332,  82,         33) /* InitGeneratedObjects */
     , (520332,  93,       1044) /* PhysicsState - Ethereal, IgnoreCollisions, Gravity */
     , (520332, 103,          2) /* GeneratorDestructionType - Destroy */
     , (520332, 145,          2) /* GeneratorEndDestructionType - Destroy */
     , (520332, 267,        180) /* Lifespan */;

INSERT INTO `weenie_properties_bool` (`object_Id`, `type`, `value`)
VALUES (520332,   1, True ) /* Stuck */
     , (520332,  11, True ) /* IgnoreCollisions */
     , (520332,  18, True ) /* Visibility */;

INSERT INTO `weenie_properties_float` (`object_Id`, `type`, `value`)
VALUES (520332,  41,      1000) /* RegenerationInterval */
     , (520332,  43,      30) /* GeneratorRadius */;

INSERT INTO `weenie_properties_string` (`object_Id`, `type`, `value`)
VALUES (520332,   1, 'Hivemind''s Stinger Gen') /* Name */;

INSERT INTO `weenie_properties_d_i_d` (`object_Id`, `type`, `value`)
VALUES (520332,   1, 0x0200026B) /* Setup */
     , (520332,   8, 0x06001066) /* Icon */;

/* Same drops as the Olthoi King, Martine and Bael'Zharon loot generators (490072-490074): 9 boss tokens, 9 Darkbeat's Lost Storage Keys, 10 piles of world boss treasure (10025), and 8359 */
INSERT INTO `weenie_properties_generator` (`object_Id`, `probability`, `weenie_Class_Id`, `delay`, `init_Create`, `max_Create`, `when_Create`, `where_Create`, `stack_Size`, `palette_Id`, `shade`, `obj_Cell_Id`, `origin_X`, `origin_Y`, `origin_Z`, `angles_W`, `angles_X`, `angles_Y`, `angles_Z`)
VALUES (520332, -1, 520331, 0, 9, 9, 1, 2, -1, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0) /* Generate Hivemind's Stinger (520331) (x9) - Scatter */
     , (520332, -1, 480608, 0, 9, 9, 1, 2, -1, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0) /* Generate Darkbeat's Lost Storage Key (480608) (x9) - Scatter */
     , (520332, -1, 10025, 0, 10, 10, 1, 64, -1, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0) /* World boss treasure (10025) x10 */
     , (520332, -1, 8359, 0, 1, 1, 1, 4, -1, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0);
