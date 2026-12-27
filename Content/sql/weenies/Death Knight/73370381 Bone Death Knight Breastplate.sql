DELETE FROM `weenie` WHERE `class_Id` = 73370381;

INSERT INTO `weenie` (`class_Id`, `class_Name`, `type`, `last_Modified`)
VALUES (73370381, 'ace73370381-bonedeathknightbreastplate', 2, '2026-12-27 00:00:00') /* Clothing */;

INSERT INTO `weenie_properties_int` (`object_Id`, `type`, `value`)
VALUES (73370381,   1,          2) /* ItemType - Armor */
     , (73370381,   3,         17) /* PaletteTemplate - Yellow */
     , (73370381,   4,       1024) /* ClothingPriority - OuterwearChest */
     , (73370381,   5,       2200) /* EncumbranceVal */
     , (73370381,   8,       1100) /* Mass */
     , (73370381,   9,        512) /* ValidLocations - ChestArmor */
     , (73370381,  16,          1) /* ItemUseable - No */
     , (73370381,  19,       1631) /* Value */
     , (73370381,  27,         32) /* ArmorType - Metal */
     , (73370381,  28,        100) /* ArmorLevel */
     , (73370381,  93,       1044) /* PhysicsState - Ethereal, IgnoreCollisions, Gravity */
     , (73370381, 124,          3) /* Version */
     , (73370381, 169,  118097668) /* TsysMutationData */;

INSERT INTO `weenie_properties_bool` (`object_Id`, `type`, `value`)
VALUES (73370381,  22, True ) /* Inscribable */
     , (73370381, 100, False) /* Dyable */;

INSERT INTO `weenie_properties_float` (`object_Id`, `type`, `value`)
VALUES (73370381,  12,       0) /* Shade */
     , (73370381,  13,     1.3) /* ArmorModVsSlash */
     , (73370381,  14,       1) /* ArmorModVsPierce */
     , (73370381,  15,       1) /* ArmorModVsBludgeon */
     , (73370381,  16,     0.4) /* ArmorModVsCold */
     , (73370381,  17,     0.4) /* ArmorModVsFire */
     , (73370381,  18,     0.6) /* ArmorModVsAcid */
     , (73370381,  19,     0.4) /* ArmorModVsElectric */
     , (73370381, 110,       1) /* BulkMod */
     , (73370381, 111,     1.3) /* SizeMod */
     , (73370381, 165,       1) /* ArmorModVsNether */;

INSERT INTO `weenie_properties_string` (`object_Id`, `type`, `value`)
VALUES (73370381,   1, 'Death Knight Breastplate') /* Name */;

INSERT INTO `weenie_properties_d_i_d` (`object_Id`, `type`, `value`)
VALUES (73370381,   1, 0x020000D2) /* Setup */
     , (73370381,   3, 0x20000014) /* SoundTable */
     , (73370381,   6, 0x0400007E) /* PaletteBase */
     , (73370381,   7, 0x10000A51) /* ClothingBase */
     , (73370381,   8, 0x06000FDA) /* Icon */
     , (73370381,  22, 0x3400002B) /* PhysicsEffectTable */
     , (73370381,  36, 0x0E000012) /* MutateFilter */
     , (73370381,  46, 0x38000032) /* TsysMutationFilter */
     , (73370381,  50, 0x06006413) /* IconOverlay */;
