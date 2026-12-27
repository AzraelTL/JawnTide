DELETE FROM `weenie` WHERE `class_Id` = 73370382;

INSERT INTO `weenie` (`class_Id`, `class_Name`, `type`, `last_Modified`)
VALUES (73370382, 'ace73370382-bonedeathknightgirth', 2, '2026-12-27 00:00:00') /* Clothing */;

INSERT INTO `weenie_properties_int` (`object_Id`, `type`, `value`)
VALUES (73370382,   1,          2) /* ItemType - Armor */
     , (73370382,   3,         17) /* PaletteTemplate - Yellow */
     , (73370382,   4,       2048) /* ClothingPriority - OuterwearAbdomen */
     , (73370382,   5,       1099) /* EncumbranceVal */
     , (73370382,   8,        550) /* Mass */
     , (73370382,   9,       1024) /* ValidLocations - AbdomenArmor */
     , (73370382,  16,          1) /* ItemUseable - No */
     , (73370382,  19,        980) /* Value */
     , (73370382,  27,         32) /* ArmorType - Metal */
     , (73370382,  28,        110) /* ArmorLevel */
     , (73370382,  93,       1044) /* PhysicsState - Ethereal, IgnoreCollisions, Gravity */
     , (73370382, 124,          3) /* Version */
     , (73370382, 169,  118096132) /* TsysMutationData */;

INSERT INTO `weenie_properties_bool` (`object_Id`, `type`, `value`)
VALUES (73370382,  22, True ) /* Inscribable */
     , (73370382, 100, False) /* Dyable */;

INSERT INTO `weenie_properties_float` (`object_Id`, `type`, `value`)
VALUES (73370382,  12,       0) /* Shade */
     , (73370382,  13,     1.3) /* ArmorModVsSlash */
     , (73370382,  14,       1) /* ArmorModVsPierce */
     , (73370382,  15,       1) /* ArmorModVsBludgeon */
     , (73370382,  16,     0.4) /* ArmorModVsCold */
     , (73370382,  17,     0.4) /* ArmorModVsFire */
     , (73370382,  18,     0.6) /* ArmorModVsAcid */
     , (73370382,  19,     0.4) /* ArmorModVsElectric */
     , (73370382, 110,       1) /* BulkMod */
     , (73370382, 111,     1.5) /* SizeMod */
     , (73370382, 165,       1) /* ArmorModVsNether */;

INSERT INTO `weenie_properties_string` (`object_Id`, `type`, `value`)
VALUES (73370382,   1, 'Death Knight Girth') /* Name */;

INSERT INTO `weenie_properties_d_i_d` (`object_Id`, `type`, `value`)
VALUES (73370382,   1, 0x020000D7) /* Setup */
     , (73370382,   3, 0x20000014) /* SoundTable */
     , (73370382,   6, 0x0400007E) /* PaletteBase */
     , (73370382,   7, 0x10000A52) /* ClothingBase */
     , (73370382,   8, 0x060012F0) /* Icon */
     , (73370382,  22, 0x3400002B) /* PhysicsEffectTable */
     , (73370382,  36, 0x0E000012) /* MutateFilter */
     , (73370382,  46, 0x38000032) /* TsysMutationFilter */
     , (73370382,  50, 0x06006413) /* IconOverlay */;
