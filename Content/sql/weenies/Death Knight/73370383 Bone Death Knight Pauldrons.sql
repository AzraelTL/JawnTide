DELETE FROM `weenie` WHERE `class_Id` = 73370383;

INSERT INTO `weenie` (`class_Id`, `class_Name`, `type`, `last_Modified`)
VALUES (73370383, 'ace73370383-bonedeathknightpauldrons', 2, '2026-12-27 00:00:00') /* Clothing */;

INSERT INTO `weenie_properties_int` (`object_Id`, `type`, `value`)
VALUES (73370383,   1,          2) /* ItemType - Armor */
     , (73370383,   3,         17) /* PaletteTemplate - Yellow */
     , (73370383,   4,       4096) /* ClothingPriority - OuterwearUpperArms */
     , (73370383,   5,        720) /* EncumbranceVal */
     , (73370383,   8,        360) /* Mass */
     , (73370383,   9,       2048) /* ValidLocations - UpperArmArmor */
     , (73370383,  16,          1) /* ItemUseable - No */
     , (73370383,  19,        653) /* Value */
     , (73370383,  27,         32) /* ArmorType - Metal */
     , (73370383,  28,        110) /* ArmorLevel */
     , (73370383,  93,       1044) /* PhysicsState - Ethereal, IgnoreCollisions, Gravity */
     , (73370383, 124,          3) /* Version */
     , (73370383, 169,  118096132) /* TsysMutationData */;

INSERT INTO `weenie_properties_bool` (`object_Id`, `type`, `value`)
VALUES (73370383,  22, True ) /* Inscribable */
     , (73370383, 100, False) /* Dyable */;

INSERT INTO `weenie_properties_float` (`object_Id`, `type`, `value`)
VALUES (73370383,  12,       0) /* Shade */
     , (73370383,  13,     1.3) /* ArmorModVsSlash */
     , (73370383,  14,       1) /* ArmorModVsPierce */
     , (73370383,  15,       1) /* ArmorModVsBludgeon */
     , (73370383,  16,     0.4) /* ArmorModVsCold */
     , (73370383,  17,     0.4) /* ArmorModVsFire */
     , (73370383,  18,     0.6) /* ArmorModVsAcid */
     , (73370383,  19,     0.4) /* ArmorModVsElectric */
     , (73370383,  39,     1.1) /* DefaultScale */
     , (73370383, 110,       1) /* BulkMod */
     , (73370383, 111,       1) /* SizeMod */
     , (73370383, 165,       1) /* ArmorModVsNether */;

INSERT INTO `weenie_properties_string` (`object_Id`, `type`, `value`)
VALUES (73370383,   1, 'Death Knight Pauldrons') /* Name */;

INSERT INTO `weenie_properties_d_i_d` (`object_Id`, `type`, `value`)
VALUES (73370383,   1, 0x020000D1) /* Setup */
     , (73370383,   3, 0x20000014) /* SoundTable */
     , (73370383,   6, 0x0400007E) /* PaletteBase */
     , (73370383,   7, 0x10000A53) /* ClothingBase */
     , (73370383,   8, 0x0600130C) /* Icon */
     , (73370383,  22, 0x3400002B) /* PhysicsEffectTable */
     , (73370383,  36, 0x0E000012) /* MutateFilter */
     , (73370383,  46, 0x38000032) /* TsysMutationFilter */
     , (73370383,  50, 0x06006413) /* IconOverlay */;
