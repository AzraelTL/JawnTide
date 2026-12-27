DELETE FROM `weenie` WHERE `class_Id` = 73370303;

INSERT INTO `weenie` (`class_Id`, `class_Name`, `type`, `last_Modified`)
VALUES (73370303, 'ace73370303-deathknightpauldrons', 2, '2026-12-27 00:00:00') /* Clothing */;

INSERT INTO `weenie_properties_int` (`object_Id`, `type`, `value`)
VALUES (73370303,   1,          2) /* ItemType - Armor */
     , (73370303,   3,         39) /* PaletteTemplate - Black */
     , (73370303,   4,       4096) /* ClothingPriority - OuterwearUpperArms */
     , (73370303,   5,        720) /* EncumbranceVal */
     , (73370303,   8,        360) /* Mass */
     , (73370303,   9,       2048) /* ValidLocations - UpperArmArmor */
     , (73370303,  16,          1) /* ItemUseable - No */
     , (73370303,  19,        653) /* Value */
     , (73370303,  27,         32) /* ArmorType - Metal */
     , (73370303,  28,        110) /* ArmorLevel */
     , (73370303,  93,       1044) /* PhysicsState - Ethereal, IgnoreCollisions, Gravity */
     , (73370303, 124,          3) /* Version */
     , (73370303, 169,  118096132) /* TsysMutationData */;

INSERT INTO `weenie_properties_bool` (`object_Id`, `type`, `value`)
VALUES (73370303,  22, True ) /* Inscribable */
     , (73370303, 100, False) /* Dyable */;

INSERT INTO `weenie_properties_float` (`object_Id`, `type`, `value`)
VALUES (73370303,  12,       0) /* Shade */
     , (73370303,  13,     1.3) /* ArmorModVsSlash */
     , (73370303,  14,       1) /* ArmorModVsPierce */
     , (73370303,  15,       1) /* ArmorModVsBludgeon */
     , (73370303,  16,     0.4) /* ArmorModVsCold */
     , (73370303,  17,     0.4) /* ArmorModVsFire */
     , (73370303,  18,     0.6) /* ArmorModVsAcid */
     , (73370303,  19,     0.4) /* ArmorModVsElectric */
     , (73370303,  39,     1.1) /* DefaultScale */
     , (73370303, 110,       1) /* BulkMod */
     , (73370303, 111,       1) /* SizeMod */
     , (73370303, 165,       1) /* ArmorModVsNether */;

INSERT INTO `weenie_properties_string` (`object_Id`, `type`, `value`)
VALUES (73370303,   1, 'Death Knight Pauldrons') /* Name */;

INSERT INTO `weenie_properties_d_i_d` (`object_Id`, `type`, `value`)
VALUES (73370303,   1, 0x020000D1) /* Setup */
     , (73370303,   3, 0x20000014) /* SoundTable */
     , (73370303,   6, 0x0400007E) /* PaletteBase */
     , (73370303,   7, 0x10000A53) /* ClothingBase */
     , (73370303,   8, 0x0600130C) /* Icon */
     , (73370303,  22, 0x3400002B) /* PhysicsEffectTable */
     , (73370303,  36, 0x0E000012) /* MutateFilter */
     , (73370303,  46, 0x38000032) /* TsysMutationFilter */
     , (73370303,  50, 0x06006412) /* IconOverlay */;
