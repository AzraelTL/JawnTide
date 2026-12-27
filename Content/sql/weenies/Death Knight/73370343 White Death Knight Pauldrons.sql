DELETE FROM `weenie` WHERE `class_Id` = 73370343;

INSERT INTO `weenie` (`class_Id`, `class_Name`, `type`, `last_Modified`)
VALUES (73370343, 'ace73370343-whitedeathknightpauldrons', 2, '2026-12-27 00:00:00') /* Clothing */;

INSERT INTO `weenie_properties_int` (`object_Id`, `type`, `value`)
VALUES (73370343,   1,          2) /* ItemType - Armor */
     , (73370343,   3,          9) /* PaletteTemplate - Grey */
     , (73370343,   4,       4096) /* ClothingPriority - OuterwearUpperArms */
     , (73370343,   5,        720) /* EncumbranceVal */
     , (73370343,   8,        360) /* Mass */
     , (73370343,   9,       2048) /* ValidLocations - UpperArmArmor */
     , (73370343,  16,          1) /* ItemUseable - No */
     , (73370343,  19,        653) /* Value */
     , (73370343,  27,         32) /* ArmorType - Metal */
     , (73370343,  28,        110) /* ArmorLevel */
     , (73370343,  93,       1044) /* PhysicsState - Ethereal, IgnoreCollisions, Gravity */
     , (73370343, 124,          3) /* Version */
     , (73370343, 169,  118096132) /* TsysMutationData */;

INSERT INTO `weenie_properties_bool` (`object_Id`, `type`, `value`)
VALUES (73370343,  22, True ) /* Inscribable */
     , (73370343, 100, False) /* Dyable */;

INSERT INTO `weenie_properties_float` (`object_Id`, `type`, `value`)
VALUES (73370343,  12,       0) /* Shade */
     , (73370343,  13,     1.3) /* ArmorModVsSlash */
     , (73370343,  14,       1) /* ArmorModVsPierce */
     , (73370343,  15,       1) /* ArmorModVsBludgeon */
     , (73370343,  16,     0.4) /* ArmorModVsCold */
     , (73370343,  17,     0.4) /* ArmorModVsFire */
     , (73370343,  18,     0.6) /* ArmorModVsAcid */
     , (73370343,  19,     0.4) /* ArmorModVsElectric */
     , (73370343,  39,     1.1) /* DefaultScale */
     , (73370343, 110,       1) /* BulkMod */
     , (73370343, 111,       1) /* SizeMod */
     , (73370343, 165,       1) /* ArmorModVsNether */;

INSERT INTO `weenie_properties_string` (`object_Id`, `type`, `value`)
VALUES (73370343,   1, 'Death Knight Pauldrons') /* Name */;

INSERT INTO `weenie_properties_d_i_d` (`object_Id`, `type`, `value`)
VALUES (73370343,   1, 0x020000D1) /* Setup */
     , (73370343,   3, 0x20000014) /* SoundTable */
     , (73370343,   6, 0x0400007E) /* PaletteBase */
     , (73370343,   7, 0x10000A53) /* ClothingBase */
     , (73370343,   8, 0x0600130C) /* Icon */
     , (73370343,  22, 0x3400002B) /* PhysicsEffectTable */
     , (73370343,  36, 0x0E000012) /* MutateFilter */
     , (73370343,  46, 0x38000032) /* TsysMutationFilter */
     , (73370343,  50, 0x06006413) /* IconOverlay */;
