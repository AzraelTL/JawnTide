DELETE FROM `weenie` WHERE `class_Id` = 73370342;

INSERT INTO `weenie` (`class_Id`, `class_Name`, `type`, `last_Modified`)
VALUES (73370342, 'ace73370342-whitedeathknightgirth', 2, '2026-12-27 00:00:00') /* Clothing */;

INSERT INTO `weenie_properties_int` (`object_Id`, `type`, `value`)
VALUES (73370342,   1,          2) /* ItemType - Armor */
     , (73370342,   3,          9) /* PaletteTemplate - Grey */
     , (73370342,   4,       2048) /* ClothingPriority - OuterwearAbdomen */
     , (73370342,   5,       1099) /* EncumbranceVal */
     , (73370342,   8,        550) /* Mass */
     , (73370342,   9,       1024) /* ValidLocations - AbdomenArmor */
     , (73370342,  16,          1) /* ItemUseable - No */
     , (73370342,  19,        980) /* Value */
     , (73370342,  27,         32) /* ArmorType - Metal */
     , (73370342,  28,        110) /* ArmorLevel */
     , (73370342,  93,       1044) /* PhysicsState - Ethereal, IgnoreCollisions, Gravity */
     , (73370342, 124,          3) /* Version */
     , (73370342, 169,  118096132) /* TsysMutationData */;

INSERT INTO `weenie_properties_bool` (`object_Id`, `type`, `value`)
VALUES (73370342,  22, True ) /* Inscribable */
     , (73370342, 100, False) /* Dyable */;

INSERT INTO `weenie_properties_float` (`object_Id`, `type`, `value`)
VALUES (73370342,  12,       0) /* Shade */
     , (73370342,  13,     1.3) /* ArmorModVsSlash */
     , (73370342,  14,       1) /* ArmorModVsPierce */
     , (73370342,  15,       1) /* ArmorModVsBludgeon */
     , (73370342,  16,     0.4) /* ArmorModVsCold */
     , (73370342,  17,     0.4) /* ArmorModVsFire */
     , (73370342,  18,     0.6) /* ArmorModVsAcid */
     , (73370342,  19,     0.4) /* ArmorModVsElectric */
     , (73370342, 110,       1) /* BulkMod */
     , (73370342, 111,     1.5) /* SizeMod */
     , (73370342, 165,       1) /* ArmorModVsNether */;

INSERT INTO `weenie_properties_string` (`object_Id`, `type`, `value`)
VALUES (73370342,   1, 'Death Knight Girth') /* Name */;

INSERT INTO `weenie_properties_d_i_d` (`object_Id`, `type`, `value`)
VALUES (73370342,   1, 0x020000D7) /* Setup */
     , (73370342,   3, 0x20000014) /* SoundTable */
     , (73370342,   6, 0x0400007E) /* PaletteBase */
     , (73370342,   7, 0x10000A52) /* ClothingBase */
     , (73370342,   8, 0x060012F0) /* Icon */
     , (73370342,  22, 0x3400002B) /* PhysicsEffectTable */
     , (73370342,  36, 0x0E000012) /* MutateFilter */
     , (73370342,  46, 0x38000032) /* TsysMutationFilter */
     , (73370342,  50, 0x06006413) /* IconOverlay */;
