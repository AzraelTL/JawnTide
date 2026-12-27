DELETE FROM `weenie` WHERE `class_Id` = 73370402;

INSERT INTO `weenie` (`class_Id`, `class_Name`, `type`, `last_Modified`)
VALUES (73370402, 'ace73370402-copperdeathknightgirth', 2, '2026-12-27 00:00:00') /* Clothing */;

INSERT INTO `weenie_properties_int` (`object_Id`, `type`, `value`)
VALUES (73370402,   1,          2) /* ItemType - Armor */
     , (73370402,   3,         25) /* PaletteTemplate - DarkCopperMetal */
     , (73370402,   4,       2048) /* ClothingPriority - OuterwearAbdomen */
     , (73370402,   5,       1099) /* EncumbranceVal */
     , (73370402,   8,        550) /* Mass */
     , (73370402,   9,       1024) /* ValidLocations - AbdomenArmor */
     , (73370402,  16,          1) /* ItemUseable - No */
     , (73370402,  19,        980) /* Value */
     , (73370402,  27,         32) /* ArmorType - Metal */
     , (73370402,  28,        110) /* ArmorLevel */
     , (73370402,  93,       1044) /* PhysicsState - Ethereal, IgnoreCollisions, Gravity */
     , (73370402, 124,          3) /* Version */
     , (73370402, 169,  118096132) /* TsysMutationData */;

INSERT INTO `weenie_properties_bool` (`object_Id`, `type`, `value`)
VALUES (73370402,  22, True ) /* Inscribable */
     , (73370402, 100, False) /* Dyable */;

INSERT INTO `weenie_properties_float` (`object_Id`, `type`, `value`)
VALUES (73370402,  12,       0) /* Shade */
     , (73370402,  13,     1.3) /* ArmorModVsSlash */
     , (73370402,  14,       1) /* ArmorModVsPierce */
     , (73370402,  15,       1) /* ArmorModVsBludgeon */
     , (73370402,  16,     0.4) /* ArmorModVsCold */
     , (73370402,  17,     0.4) /* ArmorModVsFire */
     , (73370402,  18,     0.6) /* ArmorModVsAcid */
     , (73370402,  19,     0.4) /* ArmorModVsElectric */
     , (73370402, 110,       1) /* BulkMod */
     , (73370402, 111,     1.5) /* SizeMod */
     , (73370402, 165,       1) /* ArmorModVsNether */;

INSERT INTO `weenie_properties_string` (`object_Id`, `type`, `value`)
VALUES (73370402,   1, 'Death Knight Girth') /* Name */;

INSERT INTO `weenie_properties_d_i_d` (`object_Id`, `type`, `value`)
VALUES (73370402,   1, 0x020000D7) /* Setup */
     , (73370402,   3, 0x20000014) /* SoundTable */
     , (73370402,   6, 0x0400007E) /* PaletteBase */
     , (73370402,   7, 0x10000A52) /* ClothingBase */
     , (73370402,   8, 0x060012F0) /* Icon */
     , (73370402,  22, 0x3400002B) /* PhysicsEffectTable */
     , (73370402,  36, 0x0E000012) /* MutateFilter */
     , (73370402,  46, 0x38000032) /* TsysMutationFilter */
     , (73370402,  50, 0x06006413) /* IconOverlay */;
