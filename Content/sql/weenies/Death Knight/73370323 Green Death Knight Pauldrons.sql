DELETE FROM `weenie` WHERE `class_Id` = 73370323;

INSERT INTO `weenie` (`class_Id`, `class_Name`, `type`, `last_Modified`)
VALUES (73370323, 'ace73370323-greendeathknightpauldrons', 2, '2026-12-27 00:00:00') /* Clothing */;

INSERT INTO `weenie_properties_int` (`object_Id`, `type`, `value`)
VALUES (73370323,   1,          2) /* ItemType - Armor */
     , (73370323,   3,          8) /* PaletteTemplate - Green */
     , (73370323,   4,       4096) /* ClothingPriority - OuterwearUpperArms */
     , (73370323,   5,        720) /* EncumbranceVal */
     , (73370323,   8,        360) /* Mass */
     , (73370323,   9,       2048) /* ValidLocations - UpperArmArmor */
     , (73370323,  16,          1) /* ItemUseable - No */
     , (73370323,  19,        653) /* Value */
     , (73370323,  27,         32) /* ArmorType - Metal */
     , (73370323,  28,        110) /* ArmorLevel */
     , (73370323,  93,       1044) /* PhysicsState - Ethereal, IgnoreCollisions, Gravity */
     , (73370323, 124,          3) /* Version */
     , (73370323, 169,  118096132) /* TsysMutationData */;

INSERT INTO `weenie_properties_bool` (`object_Id`, `type`, `value`)
VALUES (73370323,  22, True ) /* Inscribable */
     , (73370323, 100, False) /* Dyable */;

INSERT INTO `weenie_properties_float` (`object_Id`, `type`, `value`)
VALUES (73370323,  12,       0) /* Shade */
     , (73370323,  13,     1.3) /* ArmorModVsSlash */
     , (73370323,  14,       1) /* ArmorModVsPierce */
     , (73370323,  15,       1) /* ArmorModVsBludgeon */
     , (73370323,  16,     0.4) /* ArmorModVsCold */
     , (73370323,  17,     0.4) /* ArmorModVsFire */
     , (73370323,  18,     0.6) /* ArmorModVsAcid */
     , (73370323,  19,     0.4) /* ArmorModVsElectric */
     , (73370323,  39,     1.1) /* DefaultScale */
     , (73370323, 110,       1) /* BulkMod */
     , (73370323, 111,       1) /* SizeMod */
     , (73370323, 165,       1) /* ArmorModVsNether */;

INSERT INTO `weenie_properties_string` (`object_Id`, `type`, `value`)
VALUES (73370323,   1, 'Death Knight Pauldrons') /* Name */;

INSERT INTO `weenie_properties_d_i_d` (`object_Id`, `type`, `value`)
VALUES (73370323,   1, 0x020000D1) /* Setup */
     , (73370323,   3, 0x20000014) /* SoundTable */
     , (73370323,   6, 0x0400007E) /* PaletteBase */
     , (73370323,   7, 0x10000A53) /* ClothingBase */
     , (73370323,   8, 0x0600130C) /* Icon */
     , (73370323,  22, 0x3400002B) /* PhysicsEffectTable */
     , (73370323,  36, 0x0E000012) /* MutateFilter */
     , (73370323,  46, 0x38000032) /* TsysMutationFilter */
     , (73370323,  50, 0x06006413) /* IconOverlay */;
