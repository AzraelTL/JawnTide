DELETE FROM `weenie` WHERE `class_Id` = 73370232;

INSERT INTO `weenie` (`class_Id`, `class_Name`, `type`, `last_Modified`)
VALUES (73370232, 'ace73370232-redgreenskeletalrynshaygirth', 2, '2026-12-04 00:00:00') /* Clothing */;

INSERT INTO `weenie_properties_int` (`object_Id`, `type`, `value`)
VALUES (73370232,   1,          2) /* ItemType - Armor */
     , (73370232,   3,          4) /* PaletteTemplate - Brown */
     , (73370232,   4,       2048) /* ClothingPriority - OuterwearAbdomen */
     , (73370232,   5,       1099) /* EncumbranceVal */
     , (73370232,   8,        550) /* Mass */
     , (73370232,   9,       1024) /* ValidLocations - AbdomenArmor */
     , (73370232,  16,          1) /* ItemUseable - No */
     , (73370232,  19,        980) /* Value */
     , (73370232,  27,         32) /* ArmorType - Metal */
     , (73370232,  28,        110) /* ArmorLevel */
     , (73370232,  93,       1044) /* PhysicsState - Ethereal, IgnoreCollisions, Gravity */
     , (73370232, 124,          3) /* Version */
     , (73370232, 169,  118096132) /* TsysMutationData */;

INSERT INTO `weenie_properties_bool` (`object_Id`, `type`, `value`)
VALUES (73370232,  22, True ) /* Inscribable */
     , (73370232, 100, True ) /* Dyable */;

INSERT INTO `weenie_properties_float` (`object_Id`, `type`, `value`)
VALUES (73370232,  12,    0.66) /* Shade */
     , (73370232,  13,     1.3) /* ArmorModVsSlash */
     , (73370232,  14,       1) /* ArmorModVsPierce */
     , (73370232,  15,       1) /* ArmorModVsBludgeon */
     , (73370232,  16,     0.4) /* ArmorModVsCold */
     , (73370232,  17,     0.4) /* ArmorModVsFire */
     , (73370232,  18,     0.6) /* ArmorModVsAcid */
     , (73370232,  19,     0.4) /* ArmorModVsElectric */
     , (73370232, 110,       1) /* BulkMod */
     , (73370232, 111,     1.5) /* SizeMod */
     , (73370232, 165,       1) /* ArmorModVsNether */;

INSERT INTO `weenie_properties_string` (`object_Id`, `type`, `value`)
VALUES (73370232,   1, 'Skeletal Rynshay Girth') /* Name */;

INSERT INTO `weenie_properties_d_i_d` (`object_Id`, `type`, `value`)
VALUES (73370232,   1, 0x020000D7) /* Setup */
     , (73370232,   3, 0x20000014) /* SoundTable */
     , (73370232,   6, 0x0400007E) /* PaletteBase */
     , (73370232,   7, 0x10000A32) /* ClothingBase */
     , (73370232,   8, 0x060012F0) /* Icon */
     , (73370232,  22, 0x3400002B) /* PhysicsEffectTable */
     , (73370232,  36, 0x0E000012) /* MutateFilter */
     , (73370232,  46, 0x38000032) /* TsysMutationFilter */
     , (73370232,  50, 0x06006412) /* IconOverlay */;
