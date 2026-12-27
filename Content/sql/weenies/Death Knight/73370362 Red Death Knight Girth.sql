DELETE FROM `weenie` WHERE `class_Id` = 73370362;

INSERT INTO `weenie` (`class_Id`, `class_Name`, `type`, `last_Modified`)
VALUES (73370362, 'ace73370362-reddeathknightgirth', 2, '2026-12-27 00:00:00') /* Clothing */;

INSERT INTO `weenie_properties_int` (`object_Id`, `type`, `value`)
VALUES (73370362,   1,          2) /* ItemType - Armor */
     , (73370362,   3,         14) /* PaletteTemplate - Red */
     , (73370362,   4,       2048) /* ClothingPriority - OuterwearAbdomen */
     , (73370362,   5,       1099) /* EncumbranceVal */
     , (73370362,   8,        550) /* Mass */
     , (73370362,   9,       1024) /* ValidLocations - AbdomenArmor */
     , (73370362,  16,          1) /* ItemUseable - No */
     , (73370362,  19,        980) /* Value */
     , (73370362,  27,         32) /* ArmorType - Metal */
     , (73370362,  28,        110) /* ArmorLevel */
     , (73370362,  93,       1044) /* PhysicsState - Ethereal, IgnoreCollisions, Gravity */
     , (73370362, 124,          3) /* Version */
     , (73370362, 169,  118096132) /* TsysMutationData */;

INSERT INTO `weenie_properties_bool` (`object_Id`, `type`, `value`)
VALUES (73370362,  22, True ) /* Inscribable */
     , (73370362, 100, False) /* Dyable */;

INSERT INTO `weenie_properties_float` (`object_Id`, `type`, `value`)
VALUES (73370362,  12,       0) /* Shade */
     , (73370362,  13,     1.3) /* ArmorModVsSlash */
     , (73370362,  14,       1) /* ArmorModVsPierce */
     , (73370362,  15,       1) /* ArmorModVsBludgeon */
     , (73370362,  16,     0.4) /* ArmorModVsCold */
     , (73370362,  17,     0.4) /* ArmorModVsFire */
     , (73370362,  18,     0.6) /* ArmorModVsAcid */
     , (73370362,  19,     0.4) /* ArmorModVsElectric */
     , (73370362, 110,       1) /* BulkMod */
     , (73370362, 111,     1.5) /* SizeMod */
     , (73370362, 165,       1) /* ArmorModVsNether */;

INSERT INTO `weenie_properties_string` (`object_Id`, `type`, `value`)
VALUES (73370362,   1, 'Death Knight Girth') /* Name */;

INSERT INTO `weenie_properties_d_i_d` (`object_Id`, `type`, `value`)
VALUES (73370362,   1, 0x020000D7) /* Setup */
     , (73370362,   3, 0x20000014) /* SoundTable */
     , (73370362,   6, 0x0400007E) /* PaletteBase */
     , (73370362,   7, 0x10000A52) /* ClothingBase */
     , (73370362,   8, 0x060012F0) /* Icon */
     , (73370362,  22, 0x3400002B) /* PhysicsEffectTable */
     , (73370362,  36, 0x0E000012) /* MutateFilter */
     , (73370362,  46, 0x38000032) /* TsysMutationFilter */
     , (73370362,  50, 0x06006413) /* IconOverlay */;
