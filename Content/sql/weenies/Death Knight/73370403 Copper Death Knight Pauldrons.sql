DELETE FROM `weenie` WHERE `class_Id` = 73370403;

INSERT INTO `weenie` (`class_Id`, `class_Name`, `type`, `last_Modified`)
VALUES (73370403, 'ace73370403-copperdeathknightpauldrons', 2, '2026-12-27 00:00:00') /* Clothing */;

INSERT INTO `weenie_properties_int` (`object_Id`, `type`, `value`)
VALUES (73370403,   1,          2) /* ItemType - Armor */
     , (73370403,   3,         25) /* PaletteTemplate - DarkCopperMetal */
     , (73370403,   4,       4096) /* ClothingPriority - OuterwearUpperArms */
     , (73370403,   5,        720) /* EncumbranceVal */
     , (73370403,   8,        360) /* Mass */
     , (73370403,   9,       2048) /* ValidLocations - UpperArmArmor */
     , (73370403,  16,          1) /* ItemUseable - No */
     , (73370403,  19,        653) /* Value */
     , (73370403,  27,         32) /* ArmorType - Metal */
     , (73370403,  28,        110) /* ArmorLevel */
     , (73370403,  93,       1044) /* PhysicsState - Ethereal, IgnoreCollisions, Gravity */
     , (73370403, 124,          3) /* Version */
     , (73370403, 169,  118096132) /* TsysMutationData */;

INSERT INTO `weenie_properties_bool` (`object_Id`, `type`, `value`)
VALUES (73370403,  22, True ) /* Inscribable */
     , (73370403, 100, False) /* Dyable */;

INSERT INTO `weenie_properties_float` (`object_Id`, `type`, `value`)
VALUES (73370403,  12,       0) /* Shade */
     , (73370403,  13,     1.3) /* ArmorModVsSlash */
     , (73370403,  14,       1) /* ArmorModVsPierce */
     , (73370403,  15,       1) /* ArmorModVsBludgeon */
     , (73370403,  16,     0.4) /* ArmorModVsCold */
     , (73370403,  17,     0.4) /* ArmorModVsFire */
     , (73370403,  18,     0.6) /* ArmorModVsAcid */
     , (73370403,  19,     0.4) /* ArmorModVsElectric */
     , (73370403,  39,     1.1) /* DefaultScale */
     , (73370403, 110,       1) /* BulkMod */
     , (73370403, 111,       1) /* SizeMod */
     , (73370403, 165,       1) /* ArmorModVsNether */;

INSERT INTO `weenie_properties_string` (`object_Id`, `type`, `value`)
VALUES (73370403,   1, 'Death Knight Pauldrons') /* Name */;

INSERT INTO `weenie_properties_d_i_d` (`object_Id`, `type`, `value`)
VALUES (73370403,   1, 0x020000D1) /* Setup */
     , (73370403,   3, 0x20000014) /* SoundTable */
     , (73370403,   6, 0x0400007E) /* PaletteBase */
     , (73370403,   7, 0x10000A53) /* ClothingBase */
     , (73370403,   8, 0x0600130C) /* Icon */
     , (73370403,  22, 0x3400002B) /* PhysicsEffectTable */
     , (73370403,  36, 0x0E000012) /* MutateFilter */
     , (73370403,  46, 0x38000032) /* TsysMutationFilter */
     , (73370403,  50, 0x06006413) /* IconOverlay */;
