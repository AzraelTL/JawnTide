DELETE FROM `weenie` WHERE `class_Id` = 73370361;

INSERT INTO `weenie` (`class_Id`, `class_Name`, `type`, `last_Modified`)
VALUES (73370361, 'ace73370361-reddeathknightbreastplate', 2, '2026-12-27 00:00:00') /* Clothing */;

INSERT INTO `weenie_properties_int` (`object_Id`, `type`, `value`)
VALUES (73370361,   1,          2) /* ItemType - Armor */
     , (73370361,   3,         14) /* PaletteTemplate - Red */
     , (73370361,   4,       1024) /* ClothingPriority - OuterwearChest */
     , (73370361,   5,       2200) /* EncumbranceVal */
     , (73370361,   8,       1100) /* Mass */
     , (73370361,   9,        512) /* ValidLocations - ChestArmor */
     , (73370361,  16,          1) /* ItemUseable - No */
     , (73370361,  19,       1631) /* Value */
     , (73370361,  27,         32) /* ArmorType - Metal */
     , (73370361,  28,        100) /* ArmorLevel */
     , (73370361,  93,       1044) /* PhysicsState - Ethereal, IgnoreCollisions, Gravity */
     , (73370361, 124,          3) /* Version */
     , (73370361, 169,  118097668) /* TsysMutationData */;

INSERT INTO `weenie_properties_bool` (`object_Id`, `type`, `value`)
VALUES (73370361,  22, True ) /* Inscribable */
     , (73370361, 100, False) /* Dyable */;

INSERT INTO `weenie_properties_float` (`object_Id`, `type`, `value`)
VALUES (73370361,  12,       0) /* Shade */
     , (73370361,  13,     1.3) /* ArmorModVsSlash */
     , (73370361,  14,       1) /* ArmorModVsPierce */
     , (73370361,  15,       1) /* ArmorModVsBludgeon */
     , (73370361,  16,     0.4) /* ArmorModVsCold */
     , (73370361,  17,     0.4) /* ArmorModVsFire */
     , (73370361,  18,     0.6) /* ArmorModVsAcid */
     , (73370361,  19,     0.4) /* ArmorModVsElectric */
     , (73370361, 110,       1) /* BulkMod */
     , (73370361, 111,     1.3) /* SizeMod */
     , (73370361, 165,       1) /* ArmorModVsNether */;

INSERT INTO `weenie_properties_string` (`object_Id`, `type`, `value`)
VALUES (73370361,   1, 'Death Knight Breastplate') /* Name */;

INSERT INTO `weenie_properties_d_i_d` (`object_Id`, `type`, `value`)
VALUES (73370361,   1, 0x020000D2) /* Setup */
     , (73370361,   3, 0x20000014) /* SoundTable */
     , (73370361,   6, 0x0400007E) /* PaletteBase */
     , (73370361,   7, 0x10000A51) /* ClothingBase */
     , (73370361,   8, 0x06000FDA) /* Icon */
     , (73370361,  22, 0x3400002B) /* PhysicsEffectTable */
     , (73370361,  36, 0x0E000012) /* MutateFilter */
     , (73370361,  46, 0x38000032) /* TsysMutationFilter */
     , (73370361,  50, 0x06006413) /* IconOverlay */;
